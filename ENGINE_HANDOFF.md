# Red Alert Engine Handoff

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

## Known blockers and next steps

EA's archived README says the Win32 source does not fully compile and lists legacy DirectX 5/Media 5.1, Greenleaf GCL, and HMI/SOS dependencies. The original makefile also assumes Windows paths and case-insensitive filenames. Local-skirmish compatibility guards and Open Watcom-specific fixes have only been tested on the infantry translation unit.

1. Verify the isolated clone and checkpoint patch still exist.
2. Continue the local-only build in the clone: resolve remaining compatibility errors, omit unneeded network/video/audio dependencies, and adapt the build process without changing the original checkout.
3. Build and test the complete engine before implementing the Jedi roll, projectile deflection, or slow effect.
4. Keep the two existing Jedi rules edits in the game workspace intact.
