#!/usr/bin/env python3
# Party sound cues: generated, CC0.
#
# This script synthesises Party's own sound cues from sine partials and
# encodes them with ffmpeg. The output files are dedicated to the public
# domain (CC0 1.0): https://creativecommons.org/publicdomain/zero/1.0/
#
# Usage (from clients/native):
#   python3 tool/party/gen_cues.py           # write assets/sounds/party-*.mp3
#   python3 tool/party/gen_cues.py --check   # regenerate to a temp dir and
#                                            # compare with the committed files
#   python3 tool/party/gen_cues.py --compare A B
#                                            # exit 0 if A and B decode to the
#                                            # same sound (used by the tests)
#
# Loudness is matched to the upstream cue each new cue sits beside, so a
# player's per-sound volume settings mean the same thing for old and new
# sounds:
#   message-type cues (direct message, mention) -> within 1 dB of message.mp3
#   voice cues (voice lost, voice back)         -> within 1 dB of
#                                                  voice-disconnect.mp3
#   unmute-pending tick                         -> 6 dB under unmute.mp3
#   quick message cues (sent, not sent)         -> within 1 dB of unmute.mp3
# The level measure is a gated RMS (10 ms windows within 20 dB of the
# loudest window), because these clips are too short for EBU R128 gating.
#
# Needs only Python 3 and ffmpeg; no third-party Python packages.

import argparse
import math
import operator
import os
import shutil
import struct
import subprocess
import sys
import tempfile

SAMPLE_RATE = 44100
SOUNDS_DIR = os.path.normpath(
    os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..',
                 'assets', 'sounds'))

# Tolerances.
MATCH_TOLERANCE_DB = 1.0
PENDING_OFFSET_DB = -6.0
PEAK_CEILING = 0.89  # about -1 dBFS, headroom for the mp3 encoder

# Encoded-output comparison when bytes differ (another ffmpeg/lame build).
# Re-encoding the same cue can move the gated level by about half a dB, so
# allow the same 1 dB as the loudness target; the correlation below is what
# guards the content.
CHECK_MAX_LEVEL_DIFF_DB = MATCH_TOLERANCE_DB
CHECK_MAX_LENGTH_DIFF_S = 0.06
# Level and length alone cannot tell two cues apart: every cue is normalised
# to its reference level and several have similar lengths. The waveforms
# themselves must also match: the peak normalised cross-correlation, after
# aligning the onsets, must reach this value. Re-encoding the same samples
# with another encoder build or bitrate stays above about 0.98; two
# different cues score far lower.
CHECK_MIN_CORRELATION = 0.95
# Search window around the onset alignment, for encoder delay and onset
# detection jitter.
CHECK_ALIGN_SEARCH = 128


def note(freq, duration, partials, attack=0.004, decay=None):
    """One note: a sum of sine partials with a short attack and an
    exponential decay, faded to zero at the end so it never clicks."""
    n = int(round(duration * SAMPLE_RATE))
    attack_n = max(1, int(round(attack * SAMPLE_RATE)))
    release_n = max(1, int(round(0.012 * SAMPLE_RATE)))
    tau = decay if decay is not None else duration / 3.0
    out = [0.0] * n
    for i in range(n):
        t = i / SAMPLE_RATE
        value = 0.0
        for ratio, amp in partials:
            value += amp * math.sin(2.0 * math.pi * freq * ratio * t)
        env = math.exp(-t / tau)
        if i < attack_n:
            env *= i / attack_n
        if i >= n - release_n:
            env *= (n - i) / release_n
        out[i] = value * env
    return out


def silence(duration):
    return [0.0] * int(round(duration * SAMPLE_RATE))


def concat(*parts):
    out = []
    for part in parts:
        out.extend(part)
    return out


# Timbres. Each family has its own partial recipe so a player can tell the
# families apart by colour, not only by pitch.
# Message family: a soft bell (fundamental, a quiet octave and twelfth).
BELL = ((1.0, 1.0), (2.0, 0.28), (3.0, 0.08))
# Mention: brighter and glassier than the bell, so it cuts through.
GLASS = ((1.0, 1.0), (2.0, 0.45), (4.0, 0.18))
# Voice family: a hollow, woody tone (odd partials), lower register.
WOOD = ((1.0, 1.0), (3.0, 0.22), (5.0, 0.07))
# Tick: a short high click with an inharmonic partial.
TICK = ((1.0, 1.0), (2.76, 0.35))
# Quick message sent: a plucked string, richer than the bell.
PLUCK = ((1.0, 1.0), (2.0, 0.55), (3.0, 0.30), (4.0, 0.12))


def cue_direct_message():
    # Two rising notes, about 110 ms each with a 25 ms gap (E5 -> A5).
    return concat(
        note(659.26, 0.110, BELL, decay=0.060),
        silence(0.025),
        note(880.00, 0.110, BELL, decay=0.070),
        silence(0.060),
    )


def cue_mention():
    # Three quick, higher notes (C6 -> E6 -> G6).
    return concat(
        note(1046.50, 0.070, GLASS, decay=0.040),
        silence(0.020),
        note(1318.51, 0.070, GLASS, decay=0.040),
        silence(0.020),
        note(1567.98, 0.090, GLASS, decay=0.050),
        silence(0.060),
    )


def cue_unmute_pending():
    # One soft 40 ms tick.
    return concat(
        note(1760.0, 0.040, TICK, attack=0.001, decay=0.010),
        silence(0.040),
    )


def cue_voice_lost():
    # Two falling notes, low register, woody timbre (G4 -> D4).
    return concat(
        note(392.00, 0.140, WOOD, decay=0.090),
        silence(0.030),
        note(293.66, 0.200, WOOD, decay=0.120),
        silence(0.060),
    )


def cue_voice_back():
    # Two rising notes, distinct from the DM cue: lower register, woody
    # timbre and a fifth instead of a fourth (D4 -> A4).
    return concat(
        note(293.66, 0.140, WOOD, decay=0.090),
        silence(0.030),
        note(440.00, 0.200, WOOD, decay=0.120),
        silence(0.060),
    )


def cue_quick_sent():
    # Two quick notes an octave apart, rising (C5 -> C6).
    return concat(
        note(523.25, 0.060, PLUCK, decay=0.030),
        silence(0.012),
        note(1046.50, 0.090, PLUCK, decay=0.040),
        silence(0.040),
    )


def cue_quick_not_sent():
    # Two low, equal knocks (A3, A3): no rise, so it never reads as "sent".
    return concat(
        note(220.00, 0.060, WOOD, attack=0.002, decay=0.028),
        silence(0.045),
        note(220.00, 0.060, WOOD, attack=0.002, decay=0.028),
        silence(0.040),
    )


# (output file, synthesiser, reference file, offset from the reference in dB)
CUES = (
    ('party-direct-message.mp3', cue_direct_message, 'message.mp3', 0.0),
    ('party-mention.mp3', cue_mention, 'message.mp3', 0.0),
    ('party-unmute-pending.mp3', cue_unmute_pending, 'unmute.mp3',
     PENDING_OFFSET_DB),
    ('party-voice-lost.mp3', cue_voice_lost, 'voice-disconnect.mp3', 0.0),
    ('party-voice-back.mp3', cue_voice_back, 'voice-disconnect.mp3', 0.0),
    ('party-quick-sent.mp3', cue_quick_sent, 'unmute.mp3', 0.0),
    ('party-quick-not-sent.mp3', cue_quick_not_sent, 'unmute.mp3', 0.0),
)


def gated_rms_db(samples):
    window = int(SAMPLE_RATE * 0.010)
    energies = []
    for start in range(0, len(samples) - window + 1, window):
        chunk = samples[start:start + window]
        energies.append(sum(s * s for s in chunk) / window)
    loudest = max(energies) if energies else 0.0
    if loudest <= 0.0:
        return -120.0
    gate = loudest * (10.0 ** (-20.0 / 10.0))
    active = [e for e in energies if e >= gate]
    return 10.0 * math.log10(sum(active) / len(active))


def decode(path):
    raw = subprocess.run(
        ['ffmpeg', '-v', 'error', '-i', path, '-ac', '1', '-ar',
         str(SAMPLE_RATE), '-f', 's16le', '-'],
        check=True, stdout=subprocess.PIPE).stdout
    count = len(raw) // 2
    return [v / 32768.0 for v in struct.unpack('<%dh' % count, raw[:count * 2])]


def encode(samples, path):
    pcm = struct.pack(
        '<%dh' % len(samples),
        *(max(-32767, min(32767, int(round(s * 32767.0)))) for s in samples))
    subprocess.run(
        ['ffmpeg', '-v', 'error', '-y', '-f', 's16le', '-ar',
         str(SAMPLE_RATE), '-ac', '1', '-i', '-', '-map_metadata', '-1',
         '-fflags', '+bitexact', '-flags:a', '+bitexact', '-codec:a',
         'libmp3lame', '-b:a', '96k', '-id3v2_version', '0',
         '-write_xing', '0', path],
        check=True, input=pcm)


def scale(samples, gain_db):
    gain = 10.0 ** (gain_db / 20.0)
    return [s * gain for s in samples]


def render(out_dir, verbose=True):
    """Synthesise every cue into out_dir. Returns False if a level target
    could not be met."""
    ok = True
    for name, synth, reference, offset in CUES:
        target = gated_rms_db(decode(os.path.join(SOUNDS_DIR, reference)))
        target += offset
        samples = synth()
        samples = scale(samples, target - gated_rms_db(samples))
        peak = max(abs(s) for s in samples)
        if peak > PEAK_CEILING:
            samples = scale(samples, 20.0 * math.log10(PEAK_CEILING / peak))
        path = os.path.join(out_dir, name)
        encode(samples, path)
        decoded = decode(path)
        measured = gated_rms_db(decoded)
        # The encoder shifts the level slightly; correct once and re-encode.
        correction = target - measured
        if abs(correction) > 0.1 and max(abs(s) for s in samples) * (
                10.0 ** (correction / 20.0)) <= PEAK_CEILING:
            samples = scale(samples, correction)
            encode(samples, path)
            decoded = decode(path)
            measured = gated_rms_db(decoded)
        delta = measured - target
        within = abs(delta) <= MATCH_TOLERANCE_DB
        ok = ok and within
        if verbose:
            print('%-26s %5.0f ms  level %6.2f dB  target %6.2f dB '
                  '(%s%+.0f dB)  delta %+5.2f dB  peak %6.2f dBFS  %s' % (
                      name, 1000.0 * len(decoded) / SAMPLE_RATE, measured,
                      target, reference, offset, delta,
                      20.0 * math.log10(max(1e-9, max(abs(s) for s in decoded))),
                      'ok' if within else 'OUT OF TOLERANCE'))
    return ok


def _onset(samples):
    peak = max((abs(s) for s in samples), default=0.0)
    if peak <= 0.0:
        return 0
    threshold = 0.1 * peak
    for i, s in enumerate(samples):
        if abs(s) >= threshold:
            return i
    return 0


def correlation(a, b):
    """Peak normalised cross-correlation of two decoded clips, searched
    around the lag that lines up their onsets."""
    base = _onset(a) - _onset(b)
    best = 0.0
    for lag in range(base - CHECK_ALIGN_SEARCH, base + CHECK_ALIGN_SEARCH + 1):
        # Overlap of a[i] with b[i - lag].
        start_a = max(0, lag)
        start_b = max(0, -lag)
        n = min(len(a) - start_a, len(b) - start_b)
        if n <= 0:
            continue
        xa = a[start_a:start_a + n]
        xb = b[start_b:start_b + n]
        num = sum(map(operator.mul, xa, xb))
        den = math.sqrt(sum(map(operator.mul, xa, xa)) *
                        sum(map(operator.mul, xb, xb)))
        if den > 0.0:
            best = max(best, num / den)
    return best


def compare(path_a, path_b):
    """Returns (same, description) for two encoded files: same length and
    level within tolerance, and the same waveform."""
    a, b = decode(path_a), decode(path_b)
    length_diff = abs(len(a) - len(b)) / SAMPLE_RATE
    level_diff = abs(gated_rms_db(a) - gated_rms_db(b))
    corr = correlation(a, b)
    same = (length_diff <= CHECK_MAX_LENGTH_DIFF_S and
            level_diff <= CHECK_MAX_LEVEL_DIFF_DB and
            corr >= CHECK_MIN_CORRELATION)
    return same, ('length diff %.3f s, level diff %.2f dB, correlation %.3f'
                  % (length_diff, level_diff, corr))


def check():
    with tempfile.TemporaryDirectory() as tmp:
        ok = render(tmp)
        for name, _, _, _ in CUES:
            committed = os.path.join(SOUNDS_DIR, name)
            fresh = os.path.join(tmp, name)
            if not os.path.exists(committed):
                print('%s: missing from assets/sounds' % name)
                ok = False
                continue
            with open(committed, 'rb') as a, open(fresh, 'rb') as b:
                if a.read() == b.read():
                    print('%s: identical' % name)
                    continue
            # A different ffmpeg/lame build may encode the same samples to
            # different bytes; accept that only if the sound is the same.
            same, details = compare(committed, fresh)
            print('%s: bytes differ; %s: %s' % (
                name, details, 'equivalent' if same else 'DIFFERENT'))
            ok = ok and same
    return ok


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true',
                        help='regenerate to a temp dir and compare')
    parser.add_argument('--compare', nargs=2, metavar=('A', 'B'),
                        help='exit 0 if two files decode to the same sound')
    args = parser.parse_args()
    if shutil.which('ffmpeg') is None:
        print('ffmpeg not found on PATH', file=sys.stderr)
        return 2
    if args.compare:
        same, details = compare(*args.compare)
        print('%s: %s' % (details, 'equivalent' if same else 'DIFFERENT'))
        return 0 if same else 1
    if args.check:
        return 0 if check() else 1
    return 0 if render(SOUNDS_DIR) else 1


if __name__ == '__main__':
    sys.exit(main())
