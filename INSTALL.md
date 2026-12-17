# Install CU Feedback Helper in Chrome

CU Feedback Helper is a Chrome extension. It is not listed on the Chrome Web Store. You add it by loading the release zip in developer mode.

1. Download the zip from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest). On that page, open **Assets** and download `cu-feedback-helper-v1.0.zip`.
2. Unzip it. You need the folder that contains `manifest.json`, not the zip file itself.
   - On Windows, right-click the zip and choose **Extract All**.
   - On macOS, double-click the zip.
3. Open Chrome and go to `chrome://extensions`.
4. Turn on **Developer mode** with the toggle at the top right.
5. Click **Load unpacked**.
6. Select the unzipped folder, the one that contains `manifest.json`.
7. Pin it from the puzzle-piece menu: click the puzzle-piece icon on the Chrome toolbar, find **CU Feedback Helper**, and click the pin.

Chrome may warn that developer mode extensions are not from the Chrome Web Store. That warning is expected for this install.

The same steps work in Microsoft Edge and Brave. Open `edge://extensions` in Edge, or `brave://extensions` in Brave, turn on Developer mode, click **Load unpacked**, and select the same folder.

## Update to a new version

1. Download the new zip from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest) and unzip it.
2. If you replaced the files in the same folder you loaded before, open `chrome://extensions` and click the reload icon on **CU Feedback Helper**.
3. If you unzipped into a new folder, click **Remove** on the old extension, then click **Load unpacked** and select the new folder (the one with `manifest.json`).

## Remove it

1. Open `chrome://extensions`.
2. Find **CU Feedback Helper** and click **Remove**.
