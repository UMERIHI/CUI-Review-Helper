CU Feedback Helper installer

Windows
  Double-click install-windows.bat.

Mac
  Double-click install-mac.command.
  If macOS says it cannot be opened, that is Gatekeeper.
  Right-click install-mac.command, choose Open, then choose Open.
  If it opens as a text file, open Terminal in this folder and run:
    chmod +x install-mac.command
  Then double-click it again.

What the installer does
  It copies the extension into a fixed folder, copies that folder path,
  and opens a picture guide plus chrome://extensions.
  You still turn on Developer mode, click Load unpacked, and paste the path.
  Chrome does not allow a fully automatic install.

  Windows folder: %LOCALAPPDATA%\CU-Feedback-Helper
  Mac folder: ~/Applications/CU-Feedback-Helper
  (or ~/CU-Feedback-Helper if Applications cannot be created)

Update
  Run the same installer again. It replaces that folder.
  Then click Reload on CU Feedback Helper at chrome://extensions.

The cu-feedback-helper folder next to these files is the extension.
Leave it in place until the installer finishes.
