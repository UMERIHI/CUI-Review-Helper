# CUI Review Helper

CU Feedback Helper is an unofficial Chrome extension for the COMSATS CUOnline portal at [lhr-sis.comsats.edu.pk](https://lhr-sis.comsats.edu.pk/). On a feedback survey it selects Excellent (5-star) ratings, writes a short comment, and asks you to confirm before the form is submitted.

Current version: **1.0**. Download it from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest).

## Install in Chrome

CU Feedback Helper is not listed on the Chrome Web Store. The same steps are in [INSTALL.md](INSTALL.md). Chrome cannot install an extension with no clicks. The helper does the preparation, and you do the last three clicks.

### Easy install

1. Download [CU-Feedback-Helper-Installer-v1.0.zip](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest) from the latest release and unzip it.
2. Windows: double-click `install-windows.bat`. Mac: double-click `install-mac.command`. If macOS blocks it, right-click the file, choose **Open**, then **Open**.
3. Follow the picture guide and the installer window: turn on **Developer mode** (top right), click **Load unpacked** (top left), then paste the folder path and select that folder.
4. Pin **CU Feedback Helper** from the puzzle-piece menu.

The files are copied to `%LOCALAPPDATA%\CU-Feedback-Helper` on Windows, or `~/Applications/CU-Feedback-Helper` on Mac. Run the installer again to replace that folder when you update, then click **Reload** on the extension.

### Install by hand

Use this for `cu-feedback-helper-v1.0.zip`, or for Edge and Brave. Open `edge://extensions` or `brave://extensions` and use the same clicks.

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

### Update to a new version

1. Download the new installer zip from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest), unzip it, and run `install-windows.bat` or `install-mac.command` again.
2. Open `chrome://extensions` and click the reload icon on **CU Feedback Helper**.
3. If you installed by hand, unzip the new `cu-feedback-helper-v1.0.zip` over the same folder and click reload. If the folder path changed, click **Remove**, then **Load unpacked**, and select the folder that contains `manifest.json`.

### Remove it

1. Open `chrome://extensions`.
2. Find **CU Feedback Helper** and click **Remove**.

## Features

- Selects **Excellent (5)** on each star rating on a feedback survey.
- Fills the comment box with a short positive comment. It picks an instructor comment or a course comment from the wording already on the page.
- Asks you to **Confirm** before it submits. **Not now** leaves the form for you to edit and submit yourself.
- If the ratings, the comment box, or the submit button are missing, the prompt says what it could not find.
- Runs only on `https://lhr-sis.comsats.edu.pk/Feedback/Survey/*`.

## Screenshots

The repository image is the toolbar icon shipped with the extension:

![CU Feedback Helper toolbar icon](cu-feedback-helper/icons/icon.png)

## How to use

1. Install the extension with the steps above.
2. Open the [CUOnline portal](https://lhr-sis.comsats.edu.pk/) and sign in.
3. Open a **Feedback Survey** page.
4. The extension fills the ratings and the comment, then shows a prompt in the corner of the page.
5. Choose **Confirm** to submit, or **Not now** to review or change the answers first.
6. Click the toolbar icon for a short reminder of these steps. The prompt appears only on a feedback survey page.

## Disclaimer

CU Feedback Helper is an unofficial student tool. It is not affiliated with COMSATS. Please use it in line with your institution’s feedback policies. You are responsible for the feedback you submit.

## Credit

Developed by Numan Qamar.
