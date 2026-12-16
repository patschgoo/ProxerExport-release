# ProxerExport – downloads

Ready-to-use versions of the ProxerExport programs. The programs' own update check reads the releases here.

| Program | Release tags | File |
|---|---|---|
| ProxerExportSimple (Windows) | `simple-v…` | `ProxerExportSimple.exe` |
| ProxerExport App (Android) | `app-v…` | `ProxerExport-<version>.apk` |
| ProxerExport (Windows, Python) | `proxerexport-v…` | `ProxerExport-<version>.zip` |

Open [Releases](../../releases) and pick the newest version of your program.

## Which one? / Welches Programm?

- **ProxerExportSimple** – Windows, one .exe, no installation. Moves your Proxer.me anime and manga list to
  MyAnimeList and AniList: finds the matches, writes the import files, sends to AniList directly, checks the
  import afterwards. Built-in manual (tab "Manual"). Updates itself.
  / Windows, eine .exe ohne Installation; bringt die Proxer-Liste zu MAL und AniList. Anleitung im Reiter „Anleitung“.
- **ProxerExport App** – the same on an Android phone (64-bit, Android 7 or newer). Installs updates by itself.
  Manual under Settings → "Open the manual". Can take over the PC program's database.
  / Dasselbe auf dem Android-Handy; Anleitung unter Optionen → „Anleitung öffnen“.
- **ProxerExport** – the original, much bigger Windows program (needs Python; the .bat installs the rest), with
  extra tools: comparing lists, MangaUpdates, overwrite editor. Manual behind the "Anleitung" button.
  / Das ursprüngliche, große Programm mit vielen Zusatzwerkzeugen.

All three check this page once a day and offer new versions themselves.
/ Alle drei schauen hier einmal am Tag nach neuen Versionen.

## How new versions get here

Like AniBox-release: a built version is pushed on a branch `upload/<tag>` with the files in `upload/`
(`tools/upload.sh <tag> notes.md <file>…`). The Release workflow checks the SHA-256 files, makes the
release `<tag>` and deletes the branch, so `main` only holds this page, the workflow and the script.
