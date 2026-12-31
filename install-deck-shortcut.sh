#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${HOME}/.local/share/applications"

usage() {
  cat <<'EOF'
PoE2 Steam Deck & Linux Browser Shortcut Installer (Zero-Install, No Overlay)

Usage:
  install-deck-shortcut.sh                 Install PoE2 Trade Search shortcut (default)
  install-deck-shortcut.sh --all           Install top 3 daily shortcuts (trade, regex, dps)
  install-deck-shortcut.sh --tool <slug>   Install one specific tool shortcut
  install-deck-shortcut.sh --list          List all 7 supported PoE2 1.0 tools
  install-deck-shortcut.sh --help          Show this help message

Supported tool slugs:
  trade   -> PoE2 Trade Search Filter Builder     (https://poe2budget.com/poe2-trade-search)
  regex   -> PoE2 Waystone & Map Regex Generator  (https://poe2budget.com/poe2-map-regex)
  dps     -> PoE2 Weapon DPS Calculator           (https://poe2budget.com/poe2-dps-calculator)
  price   -> PoE2 Item Reader & Price Checker     (https://poe2budget.com/poe2-price-checker)
  anoint  -> PoE2 Amulet Anointment Recipes       (https://poe2budget.com/poe2-anointment-list)
  runes   -> PoE2 Runes & Soul Cores Reference    (https://poe2budget.com/poe2-runes-and-soul-cores)
  budget  -> PoE2 Build Gear Budget Planner       (https://poe2budget.com/poe2-build-budget)
EOF
}

tool_meta() {
  case "$1" in
    trade)
      TOOL_FILE="poe2-trade-helper.desktop"
      TOOL_NAME="PoE2 Trade Search (Zero-Install)"
      TOOL_COMMENT="Zero-install Path of Exile 2 official trade filter builder for Steam Deck & Linux"
      TOOL_URL="https://poe2budget.com/poe2-trade-search"
      ;;
    regex)
      TOOL_FILE="poe2-map-regex.desktop"
      TOOL_NAME="PoE2 Waystone Map Regex (Zero-Install)"
      TOOL_COMMENT="Path of Exile 2 Waystone & map stash regex generator with 50-char console/controller guard"
      TOOL_URL="https://poe2budget.com/poe2-map-regex"
      ;;
    dps)
      TOOL_FILE="poe2-dps-calculator.desktop"
      TOOL_NAME="PoE2 Weapon DPS Calculator (Zero-Install)"
      TOOL_COMMENT="Instant Path of Exile 2 physical, elemental, and Iron Rune weapon DPS calculator"
      TOOL_URL="https://poe2budget.com/poe2-dps-calculator"
      ;;
    price)
      TOOL_FILE="poe2-price-checker.desktop"
      TOOL_NAME="PoE2 Item Price Checker (Zero-Install)"
      TOOL_COMMENT="Client-side Path of Exile 2 item affix parser and official trade query builder"
      TOOL_URL="https://poe2budget.com/poe2-price-checker"
      ;;
    anoint)
      TOOL_FILE="poe2-anointment-list.desktop"
      TOOL_NAME="PoE2 Anointment List (Zero-Install)"
      TOOL_COMMENT="Path of Exile 2 1.0 amulet anointments and reverse liquid emotion recipe lookup"
      TOOL_URL="https://poe2budget.com/poe2-anointment-list"
      ;;
    runes)
      TOOL_FILE="poe2-runes-soul-cores.desktop"
      TOOL_NAME="PoE2 Runes & Soul Cores (Zero-Install)"
      TOOL_COMMENT="Path of Exile 2 socketable runes, soul cores, and talisman modifier reference"
      TOOL_URL="https://poe2budget.com/poe2-runes-and-soul-cores"
      ;;
    budget)
      TOOL_FILE="poe2-build-budget.desktop"
      TOOL_NAME="PoE2 Build Gear Budget (Zero-Install)"
      TOOL_COMMENT="Manual slot-by-slot Path of Exile 2 character gear budget planner"
      TOOL_URL="https://poe2budget.com/poe2-build-budget"
      ;;
    *)
      echo "Error: Unknown tool slug '$1'. Run with --list to see valid options." >&2
      exit 1
      ;;
  esac
}

detect_browser_exec() {
  local target_url="$1"

  if command -v flatpak >/dev/null 2>&1; then
    for app_id in \
      com.google.Chrome \
      com.brave.Browser \
      com.microsoft.Edge \
      org.chromium.Chromium \
      org.mozilla.firefox; do
      if flatpak info "${app_id}" >/dev/null 2>&1; then
        if [ "${app_id}" = "org.mozilla.firefox" ]; then
          printf 'flatpak run %s --new-window "%s"' "${app_id}" "${target_url}"
        else
          printf 'flatpak run %s --app="%s"' "${app_id}" "${target_url}"
        fi
        return 0
      fi
    done
  fi

  for bin in google-chrome google-chrome-stable brave-browser chromium chromium-browser microsoft-edge; do
    if command -v "${bin}" >/dev/null 2>&1; then
      printf '%s --app="%s"' "$(command -v "${bin}")" "${target_url}"
      return 0
    fi
  done

  if command -v firefox >/dev/null 2>&1; then
    printf '%s --new-window "%s"' "$(command -v firefox)" "${target_url}"
    return 0
  fi

  if command -v xdg-open >/dev/null 2>&1; then
    printf 'xdg-open "%s"' "${target_url}"
    return 0
  fi

  return 1
}

install_shortcut() {
  local slug="$1"
  tool_meta "${slug}"

  local exec_cmd
  exec_cmd="$(detect_browser_exec "${TOOL_URL}" || true)"
  if [ -z "${exec_cmd}" ]; then
    echo "Error: No supported browser (Chrome, Brave, Edge, Chromium, Firefox, or xdg-open) found." >&2
    exit 1
  fi

  mkdir -p "${APP_DIR}"
  local desktop_file="${APP_DIR}/${TOOL_FILE}"

  cat > "${desktop_file}" <<EOF
[Desktop Entry]
Name=${TOOL_NAME}
Comment=${TOOL_COMMENT}
Exec=${exec_cmd}
Type=Application
Categories=Game;Utility;
Terminal=false
StartupNotify=true
EOF

  chmod +x "${desktop_file}"
  echo "Created launcher: ${desktop_file}"
  echo "  URL:     ${TOOL_URL}"
  echo "  Command: ${exec_cmd}"
}

SELECTED_TOOLS=()

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --list)
      usage
      exit 0
      ;;
    --all)
      SELECTED_TOOLS=("trade" "regex" "dps")
      shift
      ;;
    --tool)
      if [ $# -lt 2 ]; then
        echo "Error: --tool requires a slug (e.g. --tool regex). Run with --list." >&2
        exit 1
      fi
      SELECTED_TOOLS+=("$2")
      shift 2
      ;;
    *)
      echo "Error: Unknown argument '$1'. Run with --help." >&2
      exit 1
      ;;
  esac
done

if [ ${#SELECTED_TOOLS[@]} -eq 0 ]; then
  SELECTED_TOOLS=("trade")
fi

echo ""
for slug in "${SELECTED_TOOLS[@]}"; do
  install_shortcut "${slug}"
done

echo ""
echo "Next step (Steam Deck Gaming Mode):"
echo "  1. Open Steam -> Games -> Add a Non-Steam Game to My Library..."
echo "  2. Select the newly created PoE2 shortcut(s) and click 'Add Selected Programs'"
echo "  3. Return to Gaming Mode and press the Steam button anytime to switch between PoE2 and your browser tool."
echo ""
