#!/usr/bin/env bash
set -euo pipefail

TOOL_URL="https://poe2budget.com/poe2-trade-search"
APP_DIR="${HOME}/.local/share/applications"
DESKTOP_FILE="${APP_DIR}/poe2-trade-helper.desktop"

detect_browser_exec() {
  if command -v flatpak >/dev/null 2>&1; then
    for app_id in \
      com.google.Chrome \
      com.brave.Browser \
      com.microsoft.Edge \
      org.chromium.Chromium \
      org.mozilla.firefox; do
      if flatpak info "${app_id}" >/dev/null 2>&1; then
        if [ "${app_id}" = "org.mozilla.firefox" ]; then
          printf 'flatpak run %s --new-window "%s"' "${app_id}" "${TOOL_URL}"
        else
          printf 'flatpak run %s --app="%s"' "${app_id}" "${TOOL_URL}"
        fi
        return 0
      fi
    done
  fi

  for bin in google-chrome google-chrome-stable brave-browser chromium chromium-browser microsoft-edge; do
    if command -v "${bin}" >/dev/null 2>&1; then
      printf '%s --app="%s"' "$(command -v "${bin}")" "${TOOL_URL}"
      return 0
    fi
  done

  if command -v firefox >/dev/null 2>&1; then
    printf '%s --new-window "%s"' "$(command -v firefox)" "${TOOL_URL}"
    return 0
  fi

  if command -v xdg-open >/dev/null 2>&1; then
    printf 'xdg-open "%s"' "${TOOL_URL}"
    return 0
  fi

  return 1
}

EXEC_CMD="$(detect_browser_exec || true)"
if [ -z "${EXEC_CMD}" ]; then
  echo "Error: No supported browser (Chrome, Brave, Edge, Chromium, Firefox, or xdg-open) found." >&2
  exit 1
fi

mkdir -p "${APP_DIR}"

cat > "${DESKTOP_FILE}" <<EOF
[Desktop Entry]
Name=PoE2 Trade Search (Zero-Install)
Comment=Zero-install Path of Exile 2 official trade filter builder for Steam Deck & Linux
Exec=${EXEC_CMD}
Type=Application
Categories=Game;Utility;
Terminal=false
StartupNotify=true
EOF

chmod +x "${DESKTOP_FILE}"

echo ""
echo "Created launcher: ${DESKTOP_FILE}"
echo "Command: ${EXEC_CMD}"
echo ""
echo "Next step (Steam Deck Gaming Mode):"
echo "  1. Open Steam -> Games -> Add a Non-Steam Game to My Library..."
echo "  2. Select 'PoE2 Trade Search (Zero-Install)' and click 'Add Selected Programs'"
echo "  3. Return to Gaming Mode and press the Steam button anytime to switch between PoE2 and Trade Search."
echo ""
