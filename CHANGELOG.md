# EasyDelete Changelog
All notable changes to this project will be documented in this file.

## Version 1.28

- Add account-wide opt-in item ID and item class manual-confirmation lists with slash commands.
- Leave confirmation manual for unknown identity/class when protections are enabled; retain Shift and secure-value safeguards.
- Add mock tests for modern/legacy lookup, explicit GUIDs, class protections and defaults.

## Version 1.27

- Target Retail 12.1.7 (interface 120107); validated with mock regression tests, not in-game. Update existing Classic client interface values to their current builds.
- Add regression tests for standard and item-specific confirmation, Shift, secure and secret values.
- Include the existing repository license and exclude development tests from the runtime package.

## Version 1.26 (2026-11-14):
- Hold Shift as the delete confirmation opens to skip autofill and type the Blizzard confirmation manually.

## Version 1.25 (2026-10-23):
- Removed the fallback to the first popup's edit box to avoid filling an unrelated dialog.
- Skip autofill for forbidden frames, secure-input dialogs, and secret confirmation data where the client exposes these checks.
- Synced addon version metadata across all supported clients.

## Version 1.24 (2026-10-16):
- Added the User Interface category to all TOC files for grouping in the in-game addon list on supported clients. Thanks to GnuclearGnome for the suggestion.
- Synced addon version metadata across all supported clients.

## Version 1.23 (2026-10-15):
- Updated Retail TOC interface version for World of Warcraft 12.1.5 (120105), retaining WoW Forever support (16001).
- Synced addon version metadata across all supported clients.

## Version 1.22 (2026-10-02):
- Added WoW Forever interface 16001 to the shared Retail/Forever TOC.
- Updated delete confirmation autofill to use the modern popup edit box getter, retaining older client fallbacks.
- Synced addon versions across all supported clients and documented Forever installation and in-game verification.

## Version 1.0 (2024-02-10):
- Initial release of EasyDelete.
- Auto-fills the delete confirmation for good items to streamline the item deletion process.

## Version 1.01 (2024-03-24):
- Updated addon for patch 10.2.6 (Plunderstorm).

## Version 1.02 (2024-05-08):
- Updated addon for patch 10.2.7 (The Dark Heart).

## Version 1.03 (2024-07-24):
- Updated addon for The War Within expansion.

## Version 1.04 (2024-08-15):
- Updated addon for The War Within build version 110002.

## Version 1.05 (2024-12-19):
- Updated addon for The War Within build version 110007.

## Version 1.06 (2025-02-26):
- Updated addon for The War Within build version 110100. (Undermine(d))

## Version 1.07 (2025-04-25):
- Updated addon for The War Within build version 110105. (Nightfall)

## Version 1.08 (2025-06-18):
- Updated addon for The War Within build version 110107. (Legacy of Arathor)

## Version 1.09 (2025-06-29):
- Added support for Classic and Cataclysm Classic.

## Version 1.10 (2025-07-23):
- Added support for Mists of Pandaria Classic.

## Version 1.11 (2025-08-29):
- Updated addon for The War Within build version 110205. (Ghosts of K'aresh)

## Version 1.12 (2025-09-23):
- Changed TOC version from 110205 to 110200. Incompatibility with client.
- Changed TOC in three files for Retail, MoP and Retail.

## Version 1.13 (2025-12-07):
- Updated addon for The War Within build version 110207. (The Warning)

## Version 1.14 (2026-01-15):
- Updated addon for The Burning Crusade Anniversary version 20505.

## Version 1.15 (2026-02-22):
- Updated addon for Midnight build version 120001.

## Version 1.16 (2026-04-10):
- Improved delete confirmation autofill compatibility by using the active popup edit box with a fallback for older UI behavior.
- Synced addon version numbers across Retail, Classic Era, MoP Classic, and TBC Classic TOC files.
- Removed the incorrect minimap button note from the README.

## Version 1.17 (2026-04-22):
- Updated Retail TOC interface version for World of Warcraft 12.0.5 build 120005.

## Version 1.18 (2026-04-28):
- Renamed client-specific TOC files to the recommended suffixes for Classic Era (`_Vanilla`) and Mists of Pandaria Classic (`_Mists`).
- Bumped addon version metadata across all supported TOC files.

## Version 1.19 (2026-06-15):
- Fixed delete confirmation autofill for items that require item-specific confirmation text, such as `Head of Onyxia`.

## Version 1.20 (2026-06-17):
- Updated Retail TOC interface version for World of Warcraft build 120007.

## Version 1.21 (2026-08-12):
- Updated Retail TOC interface version for World of Warcraft build 120100.
