# PoE2 Steam Deck & Linux Trade Helper (Zero-Install Browser Workflow)

A lightweight, zero-overlay price-checking & official Trade2 filter workflow for **Path of Exile 2 (1.0)** players on **Steam Deck (SteamOS Gaming Mode & Desktop Mode)**, **Bazzite**, **Arch**, and **Linux (Wayland/Gamescope)**.

> **Live Zero-Install Web Tool:** **[https://poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search)**  
> Unlimited free single-item checks & slot searches · Pure client-side parsing · No account, no login, no Electron overlay, no fake cached prices.

---

## Why This Exists

Windows price-checking overlays (Awakened PoE Trade, Exiled Exchange 2, Sidekick, etc.) rely on global X11/Windows hotkeys and transparent always-on-top windows. Under **SteamOS Gamescope** and **Wayland**:
- Global hotkeys (`Ctrl+D` / `Alt+D`) get swallowed by Gamescope
- Overlay windows steal game focus or render blank/black
- Every Proton or SteamOS update risks breaking your prefix setup

Instead of fighting overlays, **Path of Exile 2's official trade site (`pathofexile.com/trade2`)** accepts complete pre-built stat queries directly in a browser tab. This helper gives you a 1-second **Steam button switch** between PoE2 and a pre-configured zero-install filter builder.

---

## Quick Setup (60 Seconds on Steam Deck / Linux)

### Option A: One-Command Desktop Launcher (SteamOS / Linux)

Run in Konsole (Desktop Mode) or any Linux terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/WendongAI/poe2-steamdeck-trade-helper/main/install-deck-shortcut.sh | bash
```

What the script does (100% transparent — inspect [`install-deck-shortcut.sh`](./install-deck-shortcut.sh) before running):
1. Detects your installed browser (Firefox, Google Chrome, Brave, Microsoft Edge, or Flatpak browser)
2. Creates a clean `.desktop` launcher at `~/.local/share/applications/poe2-trade-helper.desktop` opening `https://poe2budget.com/poe2-trade-search`
3. Prints the 2-click step to add it inside **Steam → Games → Add a Non-Steam Game…** so it runs side-by-side with PoE2 in **Gaming Mode**

### Option B: Manual Gaming Mode Setup (No Terminal Needed)

1. Switch to **Desktop Mode** (`Steam Button → Power → Switch to Desktop`)
2. Open **Steam** → **Games** → **Add a Non-Steam Game to My Library…** → select **Firefox** or **Chrome**
3. Right-click it in Steam → **Properties** → rename to `PoE2 Trade Search`
4. In **Launch Options**, append:
   ```text
   https://poe2budget.com/poe2-trade-search
   ```
5. Optional controller bindings for the browser entry:
   - Bind **L4** → `Ctrl + C`
   - Bind **R4** → `Ctrl + V`
6. Switch back to **Gaming Mode**. Press the **Steam** button mid-map to hop between Path of Exile 2 and your Trade Search tab in under a second.

---

## How to Price-Check on Controller or Docked Keyboard

### 1. Controller-Friendly (No Typing Stat Names)
Use **Search by Slot & Stats** on [poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search):
- Pick your slot (`Boots`, `Body Armour`, `Ring`, `Amulet`, `Weapon`, `Jewel`, `Crafting Base`)
- Tap quick affix chips (`+Movement Speed`, `+Maximum Life`, `+Spirit`, `+Energy Shield`, Resistances)
- Choose **Strict**, **Balanced (`Count ≥ N`)**, **Loose**, or **Craft-ready**
- Tap **Open Official Trade** — opens `pathofexile.com/trade2` with official PoE2 1.0 stat IDs pre-filled

### 2. Docked / Desktop Mode (`Ctrl+C` Item Paste)
- Hover any rare or unique item in PoE2 and press `Ctrl+C`
- Switch to **Paste Item Text** on [poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search) and paste
- Parses 100% locally in your browser against the official PoE2 1.0 stat dictionary (nothing uploaded, never invents fake prices)

---

## Companion Zero-Install PoE2 1.0 Tools (Steam Deck Tested)

- **Trade Search Filter Builder:** [https://poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search)
- **Map & Waystone Regex Generator** *(includes 50-character console/controller warning)*: [https://poe2budget.com/poe2-map-regex](https://poe2budget.com/poe2-map-regex)
- **Weapon DPS Calculator:** [https://poe2budget.com/poe2-dps-calculator](https://poe2budget.com/poe2-dps-calculator)
- **1.0 Anointment List & Oil Recipes:** [https://poe2budget.com/poe2-anointment-list](https://poe2budget.com/poe2-anointment-list)

---

## Unmatched Affix or Bug?

Open a GitHub Issue in this repository with the copied PoE2 1.0 item text or email `contact@poe2budget.com` so the static affix dictionary gets updated.

## License

MIT — see [LICENSE](./LICENSE).
