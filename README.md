# EasyDelete
**EasyDelete** is a lightweight World of Warcraft addon designed to streamline the process of deleting high-quality items. It automatically fills in the confirmation text when you attempt to delete an item that requires confirmation, saving you the time and hassle of typing it out manually.

## Features
* **Auto-Fill Confirmation:** Automatically inserts the required confirmation text (DELETE or the item-specific text) in the confirmation box when deleting high-quality or rare items.
* **Easy to Use:** Works out of the box; optional item protections can require manual confirmation.
* **Lightweight:** Minimal impact on game performance.

## Installation
Supported clients: Retail, WoW Forever (interface 16001), Classic Era, Mists of Pandaria Classic, and Classic TBC.

### CurseForge App
Install **EasyDelete** through the CurseForge app for your WoW client. The app will place the addon in the correct `Interface/AddOns` folder automatically.

### Manual installation
* **Download the Addon:** Download the ZIP file from CurseForge or this repository's release page.
* **Extract the ZIP File:** Unzip it into the `Interface/AddOns` folder for your WoW client:
  * `_retail_/Interface/AddOns`
  * `_classic_era_/Interface/AddOns` for Classic Era
  * `_classic_/Interface/AddOns` for Mists of Pandaria Classic
  * `_anniversary_/Interface/AddOns` for Classic TBC
* **Check the Folder Name:** Make sure the final addon folder is named `EasyDelete`.
* **WoW Forever:** Extract into the `Interface/AddOns` folder of your Forever installation. The shared `EasyDelete.toc` supports both Retail and Forever; no file renaming is needed.
* **Verify Installation:** Restart World of Warcraft or reload your UI with `/reload`.

## Usage
With default settings, the addon works automatically. When you try to delete an item that requires confirmation, the confirmation box will auto-populate with the necessary confirmation text. Just click "Okay", and the item will be deleted.

For a quick compatibility check in Forever, use `/reload`, open a delete confirmation for an expendable item, and verify that the required text is filled and the confirmation button becomes enabled. Cancel the dialog after checking. Also check an item that requires its name as confirmation, if available. Initial in-game testing on Forever build 1.60.1.70170 was reported to work.

## Optional manual-confirmation protections

- `/ed protect 12345` or `/ed protect <item link>`: keep Blizzard's text confirmation manual for that item ID.
- `/ed unprotect 12345`: remove the explicit item protection.
- `/ed type equipment on`: require manual confirmation for all weapons and armor. Use `off` to remove that class protection.
- `/ed type consumables on`, `/ed type recipes on`, etc. Other names: weapons, armor, containers, gems, reagents, projectiles, tradegoods, enhancements, quivers, quest, keys, miscellaneous, glyphs and battlepets. Numeric item class IDs are also accepted.
- `/ed status`: list protected IDs and classes. `/easydelete` is an alternative to `/ed`.
- Hold Shift while opening a delete confirmation to bypass autofill for that dialog regardless of settings.

Protection settings are account-wide and default to empty. If any protection is active and the relevant item or its required type cannot be identified safely, autofill is skipped. EasyDelete changes only text for existing Blizzard text-confirmation dialogs; it does not prevent deletion on its own, add confirmation dialogs for items that do not normally require them, or press Okay. Protected items can still be deleted by typing Blizzard's confirmation and clicking it yourself.

Compatible item lookup follows Blizzard's [Retail dialog definition](https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_StaticPopup_Game/Mainline/GameDialogDefs.lua), [Forever dialog definition](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_StaticPopup_Game/Mainline/GameDialogDefs.lua) and [item API declarations](https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua), using the explicit item GUID where supplied or the cursor otherwise.

### Validation

Run `lua tests/smoke.lua` from the repository root. Mock tests check normal and item-specific autofill, explicit IDs, item classes, cursor/GUID lookup, unreadable metadata and the existing Shift/secure bypass. Live-client behavior and layout should still be checked with expendable items, cancelling the dialog instead of deleting.

## Support
If you encounter any issues or have suggestions for improvements, please feel free to reach out or submit an issue on the addon's repository page.

## Contribution
Contributions are welcome! If you'd like to contribute, please fork the repository and submit a pull request with your proposed changes or improvements.

## License
This addon is released under the GPL-3.0 License. Feel free to use, modify, and distribute it as you see fit.
