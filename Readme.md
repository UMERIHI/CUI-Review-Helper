# CUI Review Helper

CU Feedback Helper is an unofficial Chrome extension for the COMSATS CUOnline portal at [lhr-sis.comsats.edu.pk](https://lhr-sis.comsats.edu.pk/). On a feedback survey it selects Excellent (5-star) ratings, writes a short comment, and asks you to confirm before the form is submitted.

Current version: **1.0**. Download it from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest).

## Install in Chrome

CU Feedback Helper is not listed on the Chrome Web Store. You add it by loading the release zip in developer mode. The same steps are in [INSTALL.md](INSTALL.md).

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

### Update to a new version

1. Download the new zip from the [latest release](https://github.com/UMERIHI/CUI-Review-Helper/releases/latest) and unzip it.
2. If you replaced the files in the same folder you loaded before, open `chrome://extensions` and click the reload icon on **CU Feedback Helper**.
3. If you unzipped into a new folder, click **Remove** on the old extension, then click **Load unpacked** and select the new folder (the one with `manifest.json`).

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
