# oxbit-data: notes for Claude sessions

Pinned data for oxbit's tests and examples. See `README.md` and `MANIFEST.toml` (every file with its source, licence and checksum). Never change a pinned file in place: add a new version and update the manifest, because oracle outputs and expected results depend on exact bytes. Data must be redistributable under the licence recorded in the manifest.

## Shared standards (all oxbit repositories)

The project charter, rules and known pitfalls live in the oxbit repository: `docs/CHARTER.md` (goals, definition of done,
development rules), `docs/PITFALLS.md` (mistakes already made; do not repeat them), `docs/ROADMAP.md` (planned work) and
`docs/OREKIT-API-GUIDE.md` (how the oxbit API differs from Orekit's). Read them before changing anything here.

- **Commits:** Conventional Commits with exactly these types: `feat`, `fix`, `perf`, `refactor`, `test`, `docs`, `build`, `ci`,
  `chore`. There is no `style` type. Mark breaking changes with `!`. Check every commit subject before pushing, and do not let a
  pipe hide the check's exit status.
- **Pushes:** only `main`, only after the checks of this repository pass; then confirm with
  `git ls-remote origin refs/heads/main` that the remote has your commit (a push from a detached HEAD can silently do nothing).
  Force pushes, new repositories and visibility changes are the owner's decision.
- **Parity:** results must match Orekit 13.1.10 / Hipparchus 4.0.3 bit for bit unless a tolerance has a measured, documented cause.
  Never widen a tolerance or regenerate an expected output to make a check pass.
- **No new math outside oxbit:** if oxbit lacks something, record the gap and propose it for oxbit; do not hand-code a substitute.
  Do not add public oxbit APIs that Orekit's library lacks without an owner decision.
- **Data:** pinned snapshots only; fail on missing or stale data, never fall back silently. Directory variables must be absolute.
- **Public wording:** generic. No private projects, people, employers, machine names or home-directory paths in files or commits.
- **Shell safety:** never `rm -rf $VAR` unguarded; use `"${VAR:?}"`. Keep one `CARGO_TARGET_DIR` per checkout.
