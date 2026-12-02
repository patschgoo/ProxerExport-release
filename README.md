# ProxerExport – downloads

Ready-to-use versions of the ProxerExport programs. The programs' own update check reads the releases here.

| Program | Release tags | File |
|---|---|---|
| ProxerExportSimple (Windows) | `simple-v…` | `ProxerExportSimple.exe` |
| ProxerExport App (Android) | `app-v…` | `ProxerExport-<version>.apk` |
| ProxerExport (Windows, Python) | `proxerexport-v…` | `ProxerExport-<version>.zip` |

Open [Releases](../../releases) and pick the newest version of your program.

## How new versions get here

Like AniBox-release: a built version is pushed on a branch `upload/<tag>` with the files in `upload/`
(`tools/upload.sh <tag> notes.md <file>…`). The Release workflow checks the SHA-256 files, makes the
release `<tag>` and deletes the branch, so `main` only holds this page, the workflow and the script.
