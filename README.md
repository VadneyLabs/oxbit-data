# oxbit-data

Public data for [oxbit](https://github.com/VadneyLabs/oxbit), the native-Rust port of Orekit. It has two jobs:

1. **Starter data** for users: current-style EOP, leap-second tables, space-weather files, JPL planetary ephemerides and
   openly licensed gravity-field excerpts, in the file names oxbit (and Orekit) recognise. It plays the role that
   [orekit-data](https://gitlab.orekit.org/orekit/orekit-data) plays for Orekit.
2. **Large test inputs** that oxbit's differential tests need but that do not belong in the code repository.

Only files whose licence audit verdict is OK or OK-with-attribution are here (see `docs/LICENSING.md` in oxbit). Anything
whose terms are restricted or unverified (ITU-R P.834 grids, NeQuick CCIR/MODIP, INPOP, GPT2 grids) is in a separate
private repository and is not part of this one.

## Layout

| Directory | Contents |
|---|---|
| `eop/` | IERS Earth orientation parameters (`finals2000A.all`, C04) |
| `leap-seconds/` | `UTC-TAI.history`, `tai-utc.dat`, `LeapSecond.dat` |
| `space-weather/` | CelesTrak/CSSI SpaceWeather-All snapshot |
| `ephemerides/` | JPL DE430/DE440 Chebyshev records (the DE440 and 2010 DE430 files are truncated test excerpts) |
| `gravity/` | EGM96/EGM2008/GRGM1200B excerpts |
| `tests/<crate>/...` | large test inputs used only by one crate's tests |

`MANIFEST.toml` lists every file with its kind, origin URL, licence/terms, attribution text, sha256 and the oxbit tests that use it.
`scripts/verify.sh` checks the sha256 of every file and reports unlisted ones.

## Licence

This repository is a **collection of third-party data**. It is not licensed under Apache-2.0 as a whole: every file keeps the
terms of its originator, summarised per file in `MANIFEST.toml` and per originator in `NOTICE`. In short: IERS, USNO, NASA/JPL, NGA and
US-government products are free to use; IGS, CelesTrak/CSSI and TU Wien files require citation/acknowledgment (the GFZ Kp/Ap
part of the space-weather file is CC BY 4.0). Where files were edited or truncated (marked in the manifest) they are not the
originals. Keep the attribution text from the manifest when you redistribute any file. No warranty. The repository layout,
`MANIFEST.toml`, scripts and this README are available under Apache-2.0.

## How oxbit finds it

Tests and tools look for the data directory in this order: environment variable `OXBIT_DATA_DIR`, then the sibling
directory `../oxbit-data` next to the oxbit checkout. Tests that need a file that is missing print a `SKIP` line and pass.
Applications point `DataSources::add_directory` (crate `oxbit-context`) at the directory, or load the files into a database
and pass them as bytes; see `docs/DATA-SOURCES.md` and `docs/DATA-IN-PRODUCTION.md` in oxbit.

```sh
git clone https://github.com/VadneyLabs/oxbit
git clone https://github.com/VadneyLabs/oxbit-data     # next to it, or: export OXBIT_DATA_DIR=/path/to/oxbit-data
oxbit-data/scripts/verify.sh
```

