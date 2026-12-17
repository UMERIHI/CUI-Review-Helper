# Install CU Feedback Helper in Chrome

CU Feedback Helper is a Chrome extension. It is not listed on the Chrome Web Store. Chrome does not allow a fully automatic install, so the helper copies the files and opens the pages. You still turn on Developer mode, click Load unpacked, and choose the folder.

## Easy install

1. Download [CU-Feedback-Helper-Installer-v1.0.zip](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest) from the latest release Assets and unzip it.
2. Windows: double-click `install-windows.bat`.
   Mac: double-click `install-mac.command`. If macOS says the file cannot be opened, right-click it, choose **Open**, then **Open**.
3. A picture guide opens, then the Extensions page. The installer window waits at each step:
   - Turn on **Developer mode** (the switch at the top right). Press Enter in the installer window.
   - Click **Load unpacked** (top left). Press Enter.
   - Paste the folder path. On Windows, click the address bar, press **Ctrl+V**, press **Enter**, then click **Select Folder**. On Mac, press **Command+Shift+G**, paste, press **Enter**, then click **Select**.
4. Pin **CU Feedback Helper** from the puzzle-piece menu on the Chrome toolbar.

The extension is copied to a fixed folder, and that path is placed on the clipboard:

- Windows: `%LOCALAPPDATA%\CU-Feedback-Helper`
- Mac: `~/Applications/CU-Feedback-Helper`

Running the installer again replaces that folder, which is how you update.

Chrome may warn that developer mode extensions are not from the Chrome Web Store. That warning is expected.

## Install by hand

Use this if you downloaded `cu-feedback-helper-v1.0.zip`, or if you use Edge or Brave. The same steps work in Microsoft Edge (`edge://extensions`) and Brave (`brave://extensions`).

1. Download the zip from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest). On that page, open **Assets** and download `cu-feedback-helper-v1.0.zip`.
2. Unzip it. You need the folder that contains `manifest.json`, not the zip file itself.
   - On Windows, right-click the zip and choose **Extract All**.
   - On macOS, double-click the zip.
3. Open Chrome and go to `chrome://extensions`.
4. Turn on **Developer mode** with the toggle at the top right.
5. Click **Load unpacked**.
6. Select the unzipped folder, the one that contains `manifest.json`.
7. Pin it from the puzzle-piece menu: click the puzzle-piece icon on the Chrome toolbar, find **CU Feedback Helper**, and click the pin.

## Update to a new version

1. Download the new installer zip from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest), unzip it, and run `install-windows.bat` or `install-mac.command` again. It replaces the same folder.
2. Open `chrome://extensions` and click the reload icon on **CU Feedback Helper**.
3. If you installed by hand from `cu-feedback-helper-v1.0.zip` instead, unzip the new copy over the same folder and click reload. If you unzipped into a new folder, click **Remove**, then **Load unpacked**, and select the folder that contains `manifest.json`.

## Remove it

1. Open `chrome://extensions`.
2. Find **CU Feedback Helper** and click **Remove**.
