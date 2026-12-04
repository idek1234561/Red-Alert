# Red Alert Engine Handoff

## Current VanillaRA Codespace checkpoint — December 2, 2026

This section describes the separate VanillaRA fork build used for the current crash and skirmish work. The older EA/Open Watcom experiment below is a different build and remains incomplete.

- The latest previously pushed `Red-Alert` commit was `dec2087`. The vendored engine source and this handoff update must be pushed for a fresh Codespace to receive them.
- `VanillaRA-Engine/` now contains the complete modified Vanilla-Conquer source tree, based on upstream commit `9103a8e5aa9189ac222b74b5e439d0ae2c4fc39a` and incorporating local engine commit `50f5ce85e1aba7261194fd128b16e6dc8346e3f6`. See `VanillaRA-Engine/UPSTREAM.md` and preserve the included license and EA terms.
- `VanillaRA-Windows-Test-New/` is the tracked test package containing the custom executable, SDL2/OpenAL runtime libraries, rules files, and `vanilla-conquer-engine.patch`. `aftrmath-jedi-override.ini` contains the two Jedi overrides to merge into the licensed game's Aftermath rules. Full game data and extracted game assets remain local and are not committed.
- The Windows cross-build succeeded with `cmake --build /tmp/vanillara-mapfix/build-mingw-sdl2-cross --target VanillaRA -j4`. `.devcontainer/` installs checksum-pinned SDL2 and OpenAL Soft development packages; it runs `.devcontainer/build-vanillara.sh` when a Codespace is created. The executable, SDL2 DLL, and OpenAL DLL are placed in the ignored `VanillaRA-Engine/build-codespace/` directory.
- The Codespace build now enables the Vanilla Conquer OpenAL backend using checksum-pinned OpenAL Soft 1.21.0. It produces `OpenAL32.dll` alongside `vanillara.exe` and `SDL2.dll`; all three files must be together when running the custom executable on Windows. The user confirmed audio works with this runtime set.
- Crash handling now writes `VanillaRA-crash.log` and protects `TechnoClass::Fire_At` from incomplete weapon data. `PillboxShot` and the custom `TurretAP` warhead are registered in the engine.
- The Dec. 2 crash dump traced the fault to help-text rendering: a missing string-table entry was passed to the formatter. The base `CONQUER.ENG` has 522 entries, while the test package's `EXPAND3.MIX` table has 556, including expansion text IDs such as `TXT_MECHANIC` (540). Bootstrap now loads that archive when present, before the base text table. The rebuilt executable is in `VanillaRA-Windows-Test-New/vanillara.exe`; a Windows skirmish retest is still needed.
- Projectile wall collision now lets all shots pass through walls owned by their firing house, while stopping them at opposing or unowned walls. Non-wall obstacles retain their existing height behavior, and wall targeting/damage logic is unchanged. The updated test executable needs in-game verification.
- Self-healing defensive buildings now heal to full strength; mobile self-healers retain the previous half-strength cap. Clicking a wall segment pins a health bar using its remaining damage stages, and clicking elsewhere clears it. The selected bar and wall artwork redraw when that wall takes damage. The latest executable for that change was copied to `VanillaRA-Windows-Test-New/vanillara.exe` (SHA-256 `a2bec21b36df3fdb829683b3150a0ec847032da5eaf1b1fc637f88947aea14cd`). Patch parsing/reverse-application checks and the Windows target build passed; in-game behavior still needs testing.
- The latest Windows test exited normally but logged `TechnoClass::Anti_Armor` and `TechnoClass::Fire_At` diagnostics for `TurretGun`. The `TurretAP` registration was added afterward; that build still needs a Windows test.
- The Jedi has its own appended `INFANTRY_JEDI` type registered as `[JEDI]`; `[GNRL]` is restored to the original Field Marshal rules. Jedi rules use the `Sniper` weapon with an invisible projectile at range 1, `Melee=yes`, and `GuardRange=5`; the engine applies damage directly to ground-level techno targets without creating a projectile. The package supplies `JEDI.SHP`. Melee infantry do not scatter or cower prone when hit. In Guard mode, the Jedi pursues targets within its configured guard range. Attack orders path to a reachable cell near the target using the full melee range, validate the destination cell's center against that range (including the exact boundary), refresh the destination if the target moves away, and clear the path when an attack starts. Melee weapon range includes a quarter-cell tolerance to prevent attack/movement oscillation at the one-cell boundary while keeping the Jedi on an adjacent cell. Eligible incoming enemy small-arms/AP bullets and non-explosive missiles are redirected toward their shooter within half a cell; arcing, dropping, cannon, explosive, incendiary, Tesla, and nuclear projectiles are excluded. Deflection creates a small spark. The Jedi explicitly bypasses the CounterStrike/Aftermath downshift gate so its appended type remains buildable without enabling other expansion units. The rebuilt package executable (`28276051ca4929c36508956918dc39513f18bdaa241bd98132bf53a2147ef00d`) imports SDL2/OpenAL; Windows in-game behavior still needs testing.
- Defensive structures Pillbox, Camouflaged Pillbox, Gun Turret, AA Gun, Tesla Coil, Flame Turret, and SAM Site can be upgraded twice (base to Level 2 and Level 2 to Level 3). Selecting an owned eligible structure displays a green up-arrow button above its health bar; click it to purchase the next level. Each level adds 25% of base HP and damage, capped at 150%. Level 2 costs twice the structure's base cost, Level 3 costs four times base cost, with the house cost bias applied.
- Production now queues items FIFO by factory category. Left-click enqueues up to five of an item (including the item currently in production); the sidebar shows queued counts. Right-click removes one matching queued item, or retains the original pause/cancel behavior if no matching queue entry exists. Once a queued building finishes, the next building starts immediately even if earlier completed buildings are still waiting for placement. While an earlier building awaits placement, the sidebar shows the ready output and the next building's progress separately. Factory relinking now clears stale associations in both sidebar implementations, preventing an old icon from placing the next queued structure. Clicking a different build icon while a completed building waits for placement enqueues the selected item rather than entering placement for the completed one. The Jedi costs 1,000 in base and Aftermath rules and has a per-player build limit of one, including production and queued items.
- The updated Windows package executable was built successfully and copied to `VanillaRA-Windows-Test-New/vanillara.exe` (SHA-256 `92c8ea3e275dfdd0ff3fb4686e0e756fd52debda505434c53e2211b6a7160bb9`); the engine patch was regenerated from the modified source and reverse-application checked. No Windows gameplay test has been performed for these queue or upgrade changes.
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
- Turrets and pillboxes with extra HP, self-healing, and the ability to shoot over walls. No slow effect is intended.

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
3. Build and test the complete engine before implementing the Jedi roll or projectile deflection.
4. Keep the two existing Jedi rules edits in the game workspace intact.

## Paused checkpoint

- Work is paused at the user's request. No runnable custom engine, in-game test, or deflection/dodge implementation exists.
- The isolated Red Alert build remains experimental; do not copy its compatibility edits or objects into the installed game.
- The user is considering Red Alert 2 as a potentially easier modding base. This is only an option discussed, not a decision to migrate. An existing engine extension may avoid rebuilding the game engine, but true projectile deflection and reactive dodging would still need verified extension support or custom extension logic.
- On resuming, first confirm the isolated build artifacts still exist. Then ask whether to resume the Red Alert build or investigate a Red Alert 2 extension-based prototype. Preserve the existing Skirmish INI edits and do not modify the game installation without direction.
