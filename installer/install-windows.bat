@echo off
setlocal EnableExtensions
title CU Feedback Helper installer
cd /d "%~dp0"

echo CU Feedback Helper installer
echo.
echo This copies the extension into a folder and opens Chrome.
echo Chrome still needs Developer mode, Load unpacked, and the folder path.
echo.

if not defined LOCALAPPDATA (
  echo LOCALAPPDATA is not set, so the install folder cannot be chosen.
  pause
  exit /b 1
)

set "SOURCE=%~dp0cu-feedback-helper"
if not exist "%SOURCE%\manifest.json" set "SOURCE=%~dp0..\cu-feedback-helper"
if not exist "%SOURCE%\manifest.json" (
  echo Could not find the cu-feedback-helper folder next to this script.
  echo Unzip the installer and double-click install-windows.bat from that folder.
  pause
  exit /b 1
)

set "DEST=%LOCALAPPDATA%\CU-Feedback-Helper"
if /I not "%DEST%"=="%LOCALAPPDATA%\CU-Feedback-Helper" (
  echo Refusing to replace an unexpected folder:
  echo   %DEST%
  pause
  exit /b 1
)

echo Copying the extension to:
echo   %DEST%
if exist "%DEST%" rmdir /s /q "%DEST%"
if exist "%DEST%" (
  echo Could not remove the old folder. Close Chrome and run this installer again if the new copy looks incomplete.
)
if not exist "%DEST%" mkdir "%DEST%"
xcopy "%SOURCE%\*" "%DEST%\" /E /I /Y /Q >nul
if errorlevel 1 (
  echo Copy failed.
  pause
  exit /b 1
)
if not exist "%DEST%\manifest.json" (
  echo Copy failed. manifest.json is missing from:
  echo   %DEST%
  pause
  exit /b 1
)

echo.
call :CopyPath

set "GUIDE_FILE=%~dp0install-guide.html"
set "GUIDE_OUT=%TEMP%\CU-Feedback-Helper-install-guide.html"
set "GUIDE_SHOW="
if exist "%GUIDE_FILE%" (
  powershell -NoProfile -EncodedCommand "JABFAHIAcgBvAHIAQQBjAHQAaQBvAG4AUAByAGUAZgBlAHIAZQBuAGMAZQAgAD0AIAAnAFMAdABvAHAAJwAKACQAcwByAGMAIAA9ACAAWwBTAHkAcwB0AGUAbQAuAEkATwAuAEYAaQBsAGUAXQA6ADoAUgBlAGEAZABBAGwAbABUAGUAeAB0ACgAJABlAG4AdgA6AEcAVQBJAEQARQBfAEYASQBMAEUAKQAKACQAbgBlAGUAZABsAGUAIAA9ACAAJwB3AGkAbgBkAG8AdwAuAEkATgBTAFQAQQBMAEwAXwBJAE4ARgBPACAAPQAgAHsAIABvAHMAOgAgACIAIgAsACAAcABhAHQAaAA6ACAAIgAiACAAfQA7ACcACgBpAGYAIAAoAC0AbgBvAHQAIAAkAHMAcgBjAC4AQwBvAG4AdABhAGkAbgBzACgAJABuAGUAZQBkAGwAZQApACkAIAB7ACAAdABoAHIAbwB3ACAAJwBnAHUAaQBkAGUAIABwAGwAYQBjAGUAaABvAGwAZABlAHIAIABtAGkAcwBzAGkAbgBnACcAIAB9AAoAJABqAHMAbwBuACAAPQAgACQAZQBuAHYAOgBEAEUAUwBUACAAfAAgAEMAbwBuAHYAZQByAHQAVABvAC0ASgBzAG8AbgAgAC0AQwBvAG0AcAByAGUAcwBzAAoAJABsAGkAbgBlACAAPQAgACcAdwBpAG4AZABvAHcALgBJAE4AUwBUAEEATABMAF8ASQBOAEYATwAgAD0AIAB7ACAAbwBzADoAIAAiAHcAaQBuAGQAbwB3AHMAIgAsACAAcABhAHQAaAA6ACAAJwAgACsAIAAkAGoAcwBvAG4AIAArACAAJwAgAH0AOwAnAAoAJABzAHIAYwAgAD0AIAAkAHMAcgBjAC4AUgBlAHAAbABhAGMAZQAoACQAbgBlAGUAZABsAGUALAAgACQAbABpAG4AZQApAAoAJAB1AHQAZgA4ACAAPQAgAE4AZQB3AC0ATwBiAGoAZQBjAHQAIABTAHkAcwB0AGUAbQAuAFQAZQB4AHQALgBVAFQARgA4AEUAbgBjAG8AZABpAG4AZwAgACQAZgBhAGwAcwBlAAoAWwBTAHkAcwB0AGUAbQAuAEkATwAuAEYAaQBsAGUAXQA6ADoAVwByAGkAdABlAEEAbABsAFQAZQB4AHQAKAAkAGUAbgB2ADoARwBVAEkARABFAF8ATwBVAFQALAAgACQAcwByAGMALAAgACQAdQB0AGYAOAApAAoA"
  if errorlevel 1 (
    echo Could not personalize the picture guide. Copy the path from this window.
    set "GUIDE_SHOW=%GUIDE_FILE%"
  ) else (
    set "GUIDE_SHOW=%GUIDE_OUT%"
  )
) else (
  echo The picture guide is missing. Follow the text in this window.
)

set "CHROME_PF=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
set "CHROME_PF86=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
set "CHROME_LOCAL=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
set "CHROME="
if exist "%CHROME_PF%" set "CHROME=%CHROME_PF%"
if not defined CHROME if exist "%CHROME_PF86%" set "CHROME=%CHROME_PF86%"
if not defined CHROME if exist "%CHROME_LOCAL%" set "CHROME=%CHROME_LOCAL%"

echo.
if defined CHROME (
  if defined GUIDE_SHOW (
    start "" "%CHROME%" "%GUIDE_SHOW%" "chrome://extensions"
    echo Opened the picture guide, then the Extensions page, in Google Chrome.
  ) else (
    start "" "%CHROME%" "chrome://extensions"
    echo Opened the Extensions page in Google Chrome.
  )
) else (
  echo Google Chrome was not found.
  echo Looked in:
  echo   %CHROME_PF%
  echo   %CHROME_PF86%
  echo   %CHROME_LOCAL%
  echo.
  echo Opening your default browser instead.
  echo Open Google Chrome yourself and type chrome://extensions in the address bar.
  if defined GUIDE_SHOW start "" "%GUIDE_SHOW%"
  start "" "chrome://extensions"
)

echo.
echo Use the picture guide beside the Extensions page. This window walks through the same steps.
echo.
echo Step 1 of 3. Turn on Developer mode.
echo It is the switch at the top right of the Extensions page.
set /p REPLY=Press Enter when Developer mode is on...
echo.
echo Step 2 of 3. Click Load unpacked.
echo It is the button at the top left. It appears after Developer mode is on.
set /p REPLY=Press Enter when you have clicked Load unpacked...
echo.
echo Step 3 of 3. Paste the folder path.
call :CopyPath
echo In the folder window, click the address bar, press Ctrl+V, press Enter, then click Select Folder.
echo The picture guide shows this.
set /p REPLY=Press Enter when the folder is selected...
echo.
echo Pin it from the puzzle-piece menu: click the puzzle-piece icon on the Chrome toolbar,
echo find CU Feedback Helper, and click the pin.
echo.
echo To update later, run this installer again. It replaces the same folder.
echo Then click Reload on CU Feedback Helper at chrome://extensions.
echo.
echo Press any key to close this window.
pause >nul
exit /b 0

:CopyPath
set "CLIP_PATH=%DEST%"
powershell -NoProfile -Command "Set-Clipboard -Value $env:CLIP_PATH"
if errorlevel 1 (
  echo Could not copy automatically. Select this path and copy it:
  echo   %DEST%
  exit /b 0
)
echo Copied to the clipboard:
echo   %DEST%
exit /b 0
