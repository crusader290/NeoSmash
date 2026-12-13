# NeoSmash — local Windows build

NeoSmash builds the user's own Super Smash Bros. Ultimate dump (game version **13.0.5**) as a native
Windows program. It is a modified version of [OpenSmash-Ultimate](https://github.com/OpenSmash-Ultimate/OpenSmash-Ultimate),
which grew out of WindowSmash, and carries all of OpenSmash-Ultimate's fixes and features as of its
`main` on 2026-12-11. NeoSmash adds Steam netplay and its own `.bat` launchers. The whole project is
**GPL-3.0-or-later** ([LICENSE](LICENSE), [NOTICE.md](NOTICE.md)).

**This source code does not contain the game.** It has no game files, keys or firmware: you need your own
copy of the game, dumped from your own Nintendo Switch.

Start with [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) for the handoff, then [MANIFEST.md](MANIFEST.md).

## What came from OpenSmash-Ultimate

- A Vulkan renderer by default (Direct3D 11 is a choice), and its shader preparation: Prepare Shaders compiles
  the game's shaders ahead of time and warms the driver's cache, and each start prewarms within a memory budget.
- The OpenSmash launcher (`OpenSmash.exe`, built by `tools\build_launcher.ps1` in a git checkout) with its
  one-click setup, mods (ARCropolis, Skyline plugins), settings, and the online menu.
- Online play: rollback netplay, room codes, LAN rooms, Battle Arenas, Discord sign-in and Rich Presence,
  mastery points.
- Controller options (dead zones, GameCube adapters, keyboard keys), ultrawide, low-latency display mode,
  in-game settings (F1), Linux and macOS ports, fighters as C++ source.

NeoSmash's own earlier shader work (driver-cache warming, container preparation, the startup shader list) was
replaced by OpenSmash-Ultimate's shader system in this merge. Its write-ups stay in `docs/` as history:
[NATIVE_DRIVER_CACHE.md](docs/NATIVE_DRIVER_CACHE.md), [CONTAINER_PREPARATION.md](docs/CONTAINER_PREPARATION.md),
[SHADER_COVERAGE_AUDIT.md](docs/SHADER_COVERAGE_AUDIT.md), [PRESENT_STALL_FOLLOWUP.md](docs/PRESENT_STALL_FOLLOWUP.md).

## Play this installation

| Task | Entry point |
| --- | --- |
| Set up, build, play, mods, settings | `OpenSmash.exe` (the launcher), or the `.bat` files below |
| Play offline | `Play SSBU Offline.bat` |
| Play online (lobby in `online_server.txt`) | `Play SSBU.bat` |
| Play online in the shared Steam lobby (Australia) | `Play SSBU Steam.bat` |
| Netplay with friends over Steam | `Host SSBU Steam.bat`, `Join SSBU Steam.bat` ([NETPLAY.md](NETPLAY.md)) |
| Netplay with friends by address | `launchers\Host SSBU Netplay.bat`, `launchers\Join SSBU Netplay.bat` |
| Compile all game shaders (once per game version and driver update) | `Prepare Shaders.bat` |
| Unlock base fighters, with a backup | `Unlock All Fighters.bat`, while the game is closed |
| Set up and build | `Install NeoSmash.bat` (runs `tools\install_opensmash.ps1`), `Build NeoSmash.bat`, `Configure Game Data.bat` |
| Several game versions in one folder | [docs/VERSIONS.md](docs/VERSIONS.md) (the `.bat` launchers ask which) |
| Controls, display settings, save locations | [Playing guide](docs/PLAYING.md) |
| Fresh source build | [Build guide](docs/BUILDING.md), [Install guide](docs/INSTALL.md) |

The game's log is `build/play.log`. Display pacing (`display` in the display settings) also follows a
**180 Hz** monitor (a frame every 3 refreshes), besides 60, 120 and 240 Hz.

## Updates

`tools\install_opensmash.ps1` updates this folder from **crusader290/NeoSmash**, not from OpenSmash-Ultimate:
a git checkout of `main` is fast-forwarded with `git pull`. To take newer OpenSmash-Ultimate changes, merge its
`main` again (`git fetch https://github.com/OpenSmash-Ultimate/OpenSmash-Ultimate main`, then `git merge FETCH_HEAD`).
The launcher's own release checks still read OpenSmash-Ultimate's releases unless `OPENSMASH_REPO` names another
repository.

## Develop and continue

Use the local `.venv\Scripts\python.exe` (`tools\find_python.bat` tries it first) and clang-cl. The folder also
holds generated game objects, local dependencies and caches that Git ignores; **do not reset, clean or delete
the cache** to start a handoff. OpenSmash-Ultimate's original README is kept as
[README-OPENSMASH.md](README-OPENSMASH.md); [README-UPSTREAM.md](README-UPSTREAM.md) is WindowSmash's.
