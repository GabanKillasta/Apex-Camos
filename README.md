# Apex Camos

Adds **452 local camo patterns** to weapon, pilot and Titan camo menus. Weapon pages extend through page 33. Stable IDs preserve existing selections.

Built and checked with **Ion 1.31.15 Patch 1**. The Thunderstore Ion dependency is an older packaged build; install the tested [Ion GitHub release](https://github.com/r2ion/Ion/releases/tag/v1.31.15_1) if needed.

Install through a mod manager. For manual installation, extract this ZIP into its own folder under `Titanfall2/R2Northstar/packages/`, then fully restart Ion. Do not use live mod reloads for these native packages.

## Required base

Requires `Gaban_killasta-UnifiedUnlocks-1.6.3`. The profile fix is included in this ZIP. Update UnifiedUnlocks before installing this version. Keep both the base and this add-on enabled. Remove the old combined ApexTest package. The add-on deliberately contains no rendering DLL or duplicate shared atlas.

## Coverage and testing

This is an experimental release: 64 explicitly categorized Apex entries plus 388 patterns from the source collection's Apex fallback. It is not a catalog of every current Apex skin, and unverified names remain source numbers. Logical indices are 200â€“651; the existing 276 engine rows include 12 private render banks. Stock rows are preserved. Selections are local; other players see server-accepted cosmetics.

Native fixtures and static integration checks pass. Broad live gameplay, pattern switching, respawn and map-transition testing remain incomplete. Avoid forced hot reloads.

## Credits

Artwork: Respawn Entertainment / Electronic Arts. Texture collection and conversion sources: [Snowy Snowtime](https://github.com/SnowySnowtime/snow_titanfallcamosystem). Full source links and the stable catalog are included in `sources/`.
This project is AI-assisted. Third-party artwork and code retain their original ownership and notices.

## Repository and downloads

Text scripts and metadata are in `package/`. Complete install/upload ZIPs are attached to this repository's GitHub releases, including binary textures/models that are too large for ordinary Git commits. `ASSET_INDEX.json` records every payload file and SHA-256. Do not install the source tree as a complete mod without the matching release assets.

Package icon: AI-generated artwork created for this mod. See `ICON-PROMPT.md`.

## Included settings fix

This ZIP includes Large Profile Config Fix 1.0.2. A separate profile-fix package is not required, including for manual installation. It handles local settings/profile files from 16,383 bytes through 1 MiB, using the original game parser and an exact supported-engine check.

The same guarded DLL ships in the other mods in this set. When multiple copies are installed, one process-wide claim permits a single active config hook. Other copies stay idle. Existing standalone copies are also safe: the engine entry signature prevents a second hook. The older standalone package can be removed after installing these bundled versions and restarting.

Fully restart Ion after installing or removing a package with native plugins. Ion discovers package plugins independently of cosmetic-module toggles, so disabling a skin alone does not unload this fix. The fix does not choose authentication/P2P consent for you; it preserves saved choices. Source, build instructions and tests: [Large Profile Config Fix 1.0.2](https://github.com/GabanKillasta/Large-Profile-Config-Fix/tree/v1.0.2).
