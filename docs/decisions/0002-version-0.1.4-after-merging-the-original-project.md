# 2. Version 0.1.4 after merging the original project

- Status: accepted
- Date: 2026-12-24
- Decided by: this branch's integration work, for the repository owner to confirm before publishing

## Context

This branch prepared its first release with the gamer features as `v0.1.1-alpha.1`. Meanwhile the original project's `main` moved on by 21 commits and used the same numbers for its own releases:

- `v0.1.1-alpha.1`: the Android gateway hotfix, published.
- `v0.1.2-alpha.1`: updated release metadata, published.
- `v0.1.3-alpha.1`: web push registration and web branding. Its notes are in the repository; whether it was published was not known when this was written.

A published tag must keep pointing at the commit it was built from, and Android refuses an update whose version code is not higher than the installed one. The two branches also touched the same files for the API address, the release workflow and the Android smoke test.

There were three ways to number this branch's release:

1. Keep `0.1.1` and replace the original project's release. This would rewrite a published release.
2. Use `0.1.3`, if that number turns out to be free. The prepared notes would then describe something else.
3. Use `0.1.4`, the first number neither branch has used.

## Decision

Option 3. This branch's release is `v0.1.4-alpha.1`, version `0.1.4`, with its notes in `docs/RELEASE-v0.1.4-alpha.1.md`.

- The original project's three notes files stay exactly as written.
- Builds define `PARTY_BASE_URL`. `FLUXER_BASE_URL` still works when the Party name is absent or blank, so upstream tooling keeps working. CI tests with the name that release builds use.
- **Publish reviewed alpha** creates the tag at the reviewed commit itself. If a draft release with that tag was prepared, it fills and publishes the draft. It never changes a published release.
- The signing key stays out of every job that runs build code, as before the merge.
- `platform/` now differs from the pinned upstream commit. `upstream.lock.json` declares the difference with `"pristine": false` and the hash of the changed tree.

## Consequences

- The workflow defaults, the README and the guides name `v0.1.4-alpha.1`. A test fails if the workflows' defaults name different releases.
- The version code of the build must be above that of every published release. **Build Party apps** and **Publish reviewed alpha** both check this, so a wrong number stops the release instead of reaching a phone.
- Players can update from any earlier version directly. The gateway hotfix is included, but it is not news: the notes say it shipped in 0.1.1.
- If the original project publishes a `v0.1.4-alpha.1` first, publishing here is refused and this release needs the next free number.
- The next upstream import has to reapply the web changes in `platform/` and record the new tree hash.
