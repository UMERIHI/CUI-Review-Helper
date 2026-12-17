#!/bin/bash
# Double-click installer for CU Feedback Helper on macOS.
# Chrome cannot be loaded silently. This copies the extension, copies the
# folder path, and opens a picture guide plus chrome://extensions.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

wait_enter() {
  printf '%s\n' "$1"
  read -r _ || true
}

say() {
  printf '%s\n' "$*"
}

find_source() {
  if [[ -f "${SCRIPT_DIR}/cu-feedback-helper/manifest.json" ]]; then
    printf '%s\n' "${SCRIPT_DIR}/cu-feedback-helper"
    return 0
  fi
  if [[ -f "${SCRIPT_DIR}/../cu-feedback-helper/manifest.json" ]]; then
    (cd "${SCRIPT_DIR}/../cu-feedback-helper" && pwd)
    return 0
  fi
  return 1
}

copy_path() {
  if printf '%s' "${DEST}" | pbcopy 2>/dev/null; then
    say "Copied to the clipboard:"
    say "    ${DEST}"
  else
    say "Could not copy automatically. Select this path and copy it:"
    say "    ${DEST}"
  fi
}

bake_guide() {
  GUIDE_RUNTIME=""
  if [[ ! -f "${SCRIPT_DIR}/install-guide.html" ]]; then
    say "The picture guide is missing. Follow the text in this window."
    return 0
  fi
  if ! command -v python3 >/dev/null 2>&1; then
    say "Python 3 was not found, so the guide will not show your folder path."
    GUIDE_RUNTIME="${SCRIPT_DIR}/install-guide.html"
    return 0
  fi
  GUIDE_RUNTIME="${TMPDIR:-/tmp}/CU-Feedback-Helper-install-guide.html"
  if ! GUIDE_FILE="${SCRIPT_DIR}/install-guide.html" \
    GUIDE_OUT="${GUIDE_RUNTIME}" \
    INSTALL_OS="mac" \
    DEST="${DEST}" \
    python3 - << 'PY'
import json
import os
import pathlib
import sys

src_path = pathlib.Path(os.environ["GUIDE_FILE"])
out_path = pathlib.Path(os.environ["GUIDE_OUT"])
src = src_path.read_text(encoding="utf-8")
needle = 'window.INSTALL_INFO = { os: "", path: "" };'
if needle not in src:
    sys.exit("guide placeholder missing")
line = (
    "window.INSTALL_INFO = { os: "
    + json.dumps(os.environ["INSTALL_OS"])
    + ", path: "
    + json.dumps(os.environ["DEST"])
    + " };"
)
out_path.write_text(src.replace(needle, line, 1), encoding="utf-8")
PY
  then
    say "Could not personalize the picture guide. Copy the path from this window."
    GUIDE_RUNTIME="${SCRIPT_DIR}/install-guide.html"
  fi
}

open_chrome() {
  local guide="$1"
  if [[ -n "${guide}" ]]; then
    if open -a "Google Chrome" "${guide}" "chrome://extensions"; then
      say "Opened the picture guide, then the Extensions page, in Google Chrome."
      return 0
    fi
  elif open -a "Google Chrome" "chrome://extensions"; then
    say "Opened the Extensions page in Google Chrome."
    return 0
  fi

  say "Could not open chrome://extensions in Google Chrome."
  say "Open Google Chrome, click the address bar, and type:"
  say "    chrome://extensions"
  open -a "Google Chrome" >/dev/null 2>&1 || true
  if [[ -n "${guide}" ]]; then
    open "${guide}" >/dev/null 2>&1 || true
  fi
}

say "CU Feedback Helper installer"
say ""
say "If macOS said this file could not be opened, that is Gatekeeper."
say "Close this window, right-click install-mac.command, choose Open, then choose Open."
say ""

if ! SOURCE="$(find_source)"; then
  say "Could not find the cu-feedback-helper folder next to this script."
  say "Unzip the installer and run install-mac.command from that folder."
  wait_enter "Press Enter to close. "
  exit 1
fi

DEST="${HOME}/Applications/CU-Feedback-Helper"
if ! mkdir -p "${HOME}/Applications" 2>/dev/null; then
  DEST="${HOME}/CU-Feedback-Helper"
fi

case "${DEST}" in
  "${HOME}/Applications/CU-Feedback-Helper" | "${HOME}/CU-Feedback-Helper") ;;
  *)
    say "Refusing to replace an unexpected folder: ${DEST}"
    wait_enter "Press Enter to close. "
    exit 1
    ;;
esac

say "Copying the extension to:"
say "    ${DEST}"
rm -rf "${DEST}"
mkdir -p "${DEST}"
cp -R "${SOURCE}/." "${DEST}/"
if [[ ! -f "${DEST}/manifest.json" ]]; then
  say "Copy failed. manifest.json is missing from:"
  say "    ${DEST}"
  wait_enter "Press Enter to close. "
  exit 1
fi

say ""
copy_path
bake_guide
say ""
open_chrome "${GUIDE_RUNTIME}"
say "Use the picture guide beside the Extensions page. This window walks through the same steps."
say ""

say "Step 1 of 3. Turn on Developer mode."
say "It is the switch at the top right of the Extensions page."
wait_enter "Press Enter when Developer mode is on. "
say ""

say "Step 2 of 3. Click Load unpacked."
say "It is the button at the top left. It appears after Developer mode is on."
wait_enter "Press Enter when you have clicked Load unpacked. "
say ""

say "Step 3 of 3. Paste the folder path."
copy_path
say "In the folder window, press Command+Shift+G, paste, press Enter, then click Select."
say "The picture guide shows this. On some Macs the button says Open."
wait_enter "Press Enter when the folder is selected. "
say ""

say "Pin it from the puzzle-piece menu: click the puzzle-piece icon on the Chrome toolbar,"
say "find CU Feedback Helper, and click the pin."
say ""
say "To update later, run this installer again. It replaces the same folder."
say "Then click Reload on CU Feedback Helper at chrome://extensions."
say ""
wait_enter "Press Enter to close. "
