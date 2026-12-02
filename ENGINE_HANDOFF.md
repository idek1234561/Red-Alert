# Red Alert Engine Handoff

## Current VanillaRA Codespace checkpoint — December 2, 2026

This section describes the separate VanillaRA fork build used for the current crash and skirmish work. The older EA/Open Watcom experiment below is a different build and remains incomplete.

- The latest previously pushed `Red-Alert` commit was `dec2087`. The vendored engine source and this handoff update must be pushed for a fresh Codespace to receive them.
- `VanillaRA-Engine/` now contains the complete modified Vanilla-Conquer source tree, based on upstream commit `9103a8e5aa9189ac222b74b5e439d0ae2c4fc39a` and incorporating local engine commit `50f5ce85e1aba7261194fd128b16e6dc8346e3f6`. See `VanillaRA-Engine/UPSTREAM.md` and preserve the included license and EA terms.
- `VanillaRA-Windows-Test-New/` contains the built `vanillara.exe`, matching `SDL2.dll`, test `rules.ini`, and `vanilla-conquer-engine.patch`. The patch was regenerated from the modified source and verified to apply to a clean export of the pinned upstream commit.
- The Windows cross-build succeeded with `cmake --build /tmp/vanillara-mapfix/build-mingw-sdl2-cross --target VanillaRA -j4`. `.devcontainer/` now installs the MinGW toolchain and checksum-pinned SDL2 development package; it runs `.devcontainer/build-vanillara.sh` when a Codespace is created. The resulting executable and SDL2 DLL are placed in the ignored `VanillaRA-Engine/build-codespace/` directory.
- Crash handling now writes `VanillaRA-crash.log` and protects `TechnoClass::Fire_At` from incomplete weapon data. `PillboxShot` and the custom `TurretAP` warhead are registered in the engine.
- The latest Windows test exited normally but logged `TechnoClass::Anti_Armor` and `TechnoClass::Fire_At` diagnostics for `TurretGun`. The `TurretAP` registration was added afterward; that build still needs a Windows test.
- Jedi rules use `[GNRL]`, base cost 1000, `BuildLimit=1`, and the `Sniper` weapon with an invisible projectile at range 1. The user wants a true close-range lightsaber melee attack, analogous to the built-in K9 behavior. That Jedi-specific engine behavior and matching swing animation have not been implemented.
- The full game installation, MIX archives, maps, and other local game assets were not committed. They must come from the user's legitimate game installation; a fresh Codespace will not contain them and cannot run the complete game from the repository alone.

### Resume from this checkpoint

1. Use the pushed `Red-Alert` repository and read this section first.
2. Continue from the already-patched source in `VanillaRA-Engine/`. To reproduce it from upstream, check out the pinned base commit and apply `VanillaRA-Windows-Test-New/vanilla-conquer-engine.patch`.
3. Use `.devcontainer/build-vanillara.sh` to rebuild the Windows executable. A new Codespace runs this script automatically after creating its devcontainer.
4. Test the latest executable on Windows with the user's licensed game assets and review any new `VanillaRA-crash.log`.
5. Continue by tracing the built-in K9 melee path and designing a Jedi-specific close-range attack. Verify whether the Jedi sprite contains a usable swing animation before implementing a visible saber effect.

## Goal and constraints

The user wants a separate custom engine for local skirmishes, eventually adding:

- A Jedi dodge/roll when threatened by vehicle crush.
- Projectile deflection.
- A turret projectile that temporarily slows enemies.

The user approved continuing with the original Red Alert engine, limiting the target to local skirmish, and disabling sound if needed. Do not modify the installed game or overwrite the user's existing changes in `Red Alert Skirmish/rules.ini` and `Red Alert Skirmish/aftrmath.ini`.

## Safe checkpoint

- The original EA source checkout is at `/home/codespace/.copilot/session-state/d33e6632-c05c-4e67-8b12-90121ceb3814/files/CnC_Red_Alert`, clean at commit `0dc09bb`.
- Continue experiments only in `/tmp/ra-engine-build`. The extracted Open Watcom 2 compiler is in `/tmp/openwatcom-unpacked`.
- A compatibility experiment compiled `CODE/INFANTRY.CPP` to `/tmp/INFANTRY.obj` with no errors (12 warnings). This is only one object; the full engine has not built or run.
- The isolated clone has experimental edits in `CODE/DEFINES.H`, `EXTERNS.H`, `FUNCTION.H`, `GADGET.H`, `INFANTRY.CPP`, `RAWFILE.H`, and `WATCOM.H`. The saved patch is `/home/codespace/.copilot/session-state/d33e6632-c05c-4e67-8b12-90121ceb3814/files/red-alert-engine-build-checkpoint.patch`.
- Linux case-compatibility aliases and cleaned temporary headers are under `/tmp/ra-local` and `/tmp/ra-case-headers`. If the clone still exists, keep using it; do not copy it or any build output into the game installation.
- There are no custom gameplay changes yet.

## Verified resume state

- The isolated clone is at `/tmp/ra-engine-build`, based on EA commit `0dc09bb`.
- Open Watcom 2 compiled `CODE/INFANTRY.CPP` successfully with no warnings or errors.
- The result is `/tmp/INFANTRY.obj`, a 8086-format relocatable object.
- The build used `-DLOCAL_SKIRMISH=1` and omitted video, network, audio, and Greenleaf dependencies.
- Continue from a full-object/full-link build; do not treat the infantry object as proof of a runnable executable.

## Core object checkpoint

- Successfully compiled objects: `ABSTRACT.obj`, `COMBAT.obj`, `FOOT.obj`, `MISSION.obj`, `OBJECT.obj`, `RADIO.obj`, `VESSEL.obj`, and `INFANTRY.obj`.
- Additional compatibility fixes cover local-skirmish dependency guards, legacy bool/const definitions, include self-sufficiency, and old-C++ scope declarations.
- Remaining unit translations are blocked by Watcom 2 template/operator instantiation errors in `INT.H` and enum operators, not missing EA source files.
- Do not add gameplay features until the complete object set and link stage are verified.

## Full translation batch

- Full EA source inventory: 277 C++ units.
- Successfully translated: 156 units.
- Failed translations: 121 units, primarily DOS/DirectX/DDE/network/video/audio legacy dependencies or local-skirmish stubs.
- The core combat units compiled, including infantry, foot, techno, unit, building, vessel, aircraft, bullet, mission, object, radio, combat, and rules.
- No runnable executable or successful full-engine link has been produced.
- Continue only in `/tmp/ra-engine-build`; do not copy objects or source compatibility edits into the installed game.

## Runtime unit checkpoint

- Newly verified objects: `ANIM.obj`, `CELL.obj`, and `MAP.obj`.
- `ANIM.CPP`, `CELL.CPP`, and `MAP.CPP` compile with no warnings or errors under `LOCAL_SKIRMISH=1`.
- The remaining central units (`SCENARIO`, `HOUSE`, `DISPLAY`, `CONQUER`, `INIT`) are blocked mainly by the incomplete local-session stub and legacy WOL/DirectX dependencies.
- No runnable executable or full link is present yet.

## Central runtime checkpoint

- Verified clean object translation: `ANIM.obj`, `CELL.obj`, `MAP.obj`, `SCENARIO.obj`, `HOUSE.obj`, and `DISPLAY.obj`.
- `SCENARIO`, `HOUSE`, and `DISPLAY` required local-session compatibility stubs and old-C++ loop-scope fixes.
- Central map/runtime units are now available as isolated objects.
- Next: continue with `CONQUER/INIT` and then attempt a local executable link.

## Entry-unit boundary

- `CONQUER.CPP` and `INIT.CPP` remain uncompiled.
- Remaining blockers are unavailable WOL/VQA/network/modem APIs plus incomplete local-session compatibility stubs.
- Continuing with those stubs would risk inventing an unrelated runtime implementation instead of preserving the EA engine.
- Do not attempt a full executable link until `CONQUER/INIT` are compile-verifiable and required libraries are real or deliberately replaced.

## Known blockers and next steps

EA's archived README says the Win32 source does not fully compile and lists legacy DirectX 5/Media 5.1, Greenleaf GCL, and HMI/SOS dependencies. The original makefile also assumes Windows paths and case-insensitive filenames. Local-skirmish compatibility guards and Open Watcom-specific fixes have only been tested on the infantry translation unit.

1. Verify the isolated clone and checkpoint patch still exist.
2. Continue the local-only build in the clone: resolve remaining compatibility errors, omit unneeded network/video/audio dependencies, and adapt the build process without changing the original checkout.
3. Build and test the complete engine before implementing the Jedi roll, projectile deflection, or slow effect.
4. Keep the two existing Jedi rules edits in the game workspace intact.

## Paused checkpoint

- Work is paused at the user's request. No runnable custom engine, in-game test, or deflection/dodge implementation exists.
- The isolated Red Alert build remains experimental; do not copy its compatibility edits or objects into the installed game.
- The user is considering Red Alert 2 as a potentially easier modding base. This is only an option discussed, not a decision to migrate. An existing engine extension may avoid rebuilding the game engine, but true projectile deflection and reactive dodging would still need verified extension support or custom extension logic.
- On resuming, first confirm the isolated build artifacts still exist. Then ask whether to resume the Red Alert build or investigate a Red Alert 2 extension-based prototype. Preserve the existing Skirmish INI edits and do not modify the game installation without direction.
