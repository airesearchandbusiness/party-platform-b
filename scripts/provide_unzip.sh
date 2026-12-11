#!/usr/bin/env bash
# The Flutter setup action unpacks the SDK with `unzip -q -o ARCHIVE -d DIR`.
# GitHub's Windows images stopped shipping unzip in Git Bash (image
# 20261207), so on a runner without it this puts a small unzip on PATH that
# hands the archive to 7-Zip, or else to Windows' own tar (bsdtar, which
# reads zip files). It does nothing where a real unzip exists.
set -euo pipefail

if command -v unzip >/dev/null 2>&1; then
  echo "unzip is already available: $(command -v unzip)"
  exit 0
fi

shim_dir="${RUNNER_TEMP:?RUNNER_TEMP is not set}/party-unzip-shim"
mkdir -p "$shim_dir"
cat >"$shim_dir/unzip" <<'SHIM'
#!/usr/bin/env bash
# Supports only what the Flutter setup action uses: [-q] [-o] ARCHIVE [-d DIR].
set -euo pipefail
archive=""
dest="."
while [ "$#" -gt 0 ]; do
  case "$1" in
    -q | -o | -qo | -oq) shift ;;
    -d) dest="$2"; shift 2 ;;
    -*) echo "unzip shim: unsupported option $1" >&2; exit 2 ;;
    *)
      if [ -n "$archive" ]; then
        echo "unzip shim: only one archive and no member list is supported" >&2
        exit 2
      fi
      archive="$1"; shift ;;
  esac
done
[ -n "$archive" ] || { echo "unzip shim: no archive given" >&2; exit 2; }
mkdir -p "$dest"
if command -v 7z >/dev/null 2>&1; then
  exec 7z x -y -bso0 -bsp0 "-o$dest" "$archive"
fi
for tar_exe in /c/Windows/System32/tar.exe bsdtar; do
  if command -v "$tar_exe" >/dev/null 2>&1; then
    exec "$tar_exe" -xf "$archive" -C "$dest"
  fi
done
echo "unzip shim: neither 7z nor bsdtar is available" >&2
exit 127
SHIM
chmod +x "$shim_dir/unzip"
echo "$shim_dir" >>"${GITHUB_PATH:?GITHUB_PATH is not set}"
echo "unzip shim installed in $shim_dir"
