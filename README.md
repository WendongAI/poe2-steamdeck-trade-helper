# PoE2 Steam Deck & Linux Trade Helper (Zero-Install Browser Workflow)

A lightweight, zero-overlay price-checking, official Trade2 filter, Waystone regex, and weapon DPS workflow for **Path of Exile 2 (1.0)** players on **Steam Deck (SteamOS Gaming Mode & Desktop Mode)**, **Bazzite**, **Arch**, **macOS**, and **Linux (Wayland/Gamescope)**.

> **Live Zero-Install Web Suite:** **[https://poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search)**  
> Free browser toolkit · Unlimited single-item checks & slot searches · Pure client-side parsing · No account, no PoE login, no Electron/Overwolf overlay, no Decky Loader required, no fake cached prices.

---

## Why This Exists

Windows price-checking overlays (**Awakened PoE Trade**, **Exiled Exchange 2**, **PoE Overlay II / Overwolf**, **Sidekick**) rely on global X11/Windows hotkeys and transparent always-on-top windows. Under **SteamOS Gamescope** and **Linux Wayland**:
- Global hotkeys (`Ctrl+D` / `Alt+D`) get swallowed by Gamescope or blocked by Wayland window isolation
- Overlay windows steal game focus, lag on handheld APUs, or render blank/black
- Every Proton or SteamOS update risks breaking custom prefix or Decky Loader setups

Instead of fighting overlays, **Path of Exile 2's official trade site (`pathofexile.com/trade2`)** accepts complete pre-built stat queries directly in a browser tab. This helper gives you a 1-second **Steam button switch** between PoE2 and a zero-install browser toolkit.

---

## Platform Comparison: PoE2 Budget vs Desktop Overlays

| Solution | Steam Deck Gaming Mode | Linux Wayland / Gamescope | macOS / Console | Install / Runtime | PoE Account Login | Price Source |
| --- | --- | --- | --- | --- | --- | --- |
| **PoE2 Budget (This Workflow)** | ✅ Native browser tab | ✅ Native browser tab | ✅ Any browser | **Zero install** | None | Live official `pathofexile.com/trade2` |
| **Exiled Exchange 2** | ⚠️ Fragile under Gamescope | ⚠️ Needs XWayland / workarounds | ❌ No console | Electron desktop app | Optional | Official Trade2 API |
| **PoE Overlay II (Overwolf)** | ❌ Windows-centric | ❌ Unsupported | ❌ No | Heavy Overwolf client | Optional | Official Trade2 + ads |
| **Decky Loader (`ExileDeck`)** | ⚠️ Breaks on SteamOS updates | ❌ SteamOS only | ❌ No | Root/Decky plugin | Depends on build | Varies |

---

## Quick Setup (60 Seconds on Steam Deck / Linux)

### Option A: One-Command Desktop Launcher (SteamOS / Linux)

**Install the flagship Trade Search shortcut (default):**
```bash
curl -fsSL https://raw.githubusercontent.com/WendongAI/poe2-steamdeck-trade-helper/main/install-deck-shortcut.sh | bash
```

**Install the Top 3 daily mapping shortcuts at once (Trade Search + Waystone Map Regex + Weapon DPS Calculator):**
```bash
curl -fsSL https://raw.githubusercontent.com/WendongAI/poe2-steamdeck-trade-helper/main/install-deck-shortcut.sh | bash -s -- --all
```

**Or install a single companion tool shortcut (`trade`, `regex`, `dps`, `price`, `anoint`, `runes`, `budget`):**
```bash
# Waystone & Map Regex Generator (250-char game cap, 50-char controller tip)
curl -fsSL https://raw.githubusercontent.com/WendongAI/poe2-steamdeck-trade-helper/main/install-deck-shortcut.sh | bash -s -- --tool regex

# Weapon DPS Calculator (Iron Rune + Quality comparison)
curl -fsSL https://raw.githubusercontent.com/WendongAI/poe2-steamdeck-trade-helper/main/install-deck-shortcut.sh | bash -s -- --tool dps
```

What the script does (100% transparent — inspect [`install-deck-shortcut.sh`](./install-deck-shortcut.sh) before running):
1. Detects your installed browser (Chrome, Brave, Edge, Chromium, Firefox, or Flatpak browser)
2. Creates clean `.desktop` launcher(s) in `~/.local/share/applications/` opening the selected tool in `--app` kiosk mode (no bulky browser chrome)
3. Prints the 2-click step to add them inside **Steam → Games → Add a Non-Steam Game…** so they run side-by-side with PoE2 in **Gaming Mode**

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

## Complete 7-Tool Zero-Install PoE2 1.0 Suite (Steam Deck Tested)

| Tool | Direct URL | Best For on Steam Deck / Linux |
| --- | --- | --- |
| **Trade Search Filter Builder** | [poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search) | Build official Trade2 `Count ≥ N` queries by slot chips (no typing), save multi-slot **My Build Watchlist** (3 free locally), or beam searches straight to your phone via **Offline Phone QR Handoff** |
| **Waystone & Map Regex Generator** | [poe2budget.com/poe2-map-regex](https://poe2budget.com/poe2-map-regex) | Filter 24 verified Waystone mods with a **250-character search cap counter** (50-char console manual-typing convenience reminder) |
| **Weapon DPS Calculator** | [poe2budget.com/poe2-dps-calculator](https://poe2budget.com/poe2-dps-calculator) | Calculate total Physical / Elemental / Chaos DPS and compare Iron Rune or 20% Quality upgrades |
| **Item Affix Reader & Price Checker** | [poe2budget.com/poe2-price-checker](https://poe2budget.com/poe2-price-checker) | Parse copied PoE2 1.0 item text locally against the official stat dictionary and jump straight to live Trade2 |
| **Amulet Anointment & Liquid Emotion Lookup** | [poe2budget.com/poe2-anointment-list](https://poe2budget.com/poe2-anointment-list) | Forward passive search + **reverse recipe finder** ("what can I anoint with the 3 Liquid Emotions I own?") |
| **Runes & Soul Cores Socket Calculator** | [poe2budget.com/poe2-runes-and-soul-cores](https://poe2budget.com/poe2-runes-and-soul-cores) | Interactive **1 / 2 / 3-socket comparison calculator** powered by 319 verified `ModRunes.lua` entries (exact pDPS/eDPS delta + Soul Core `Limit 1` rule) |
| **Build Gear Budget Planner** | [poe2budget.com/poe2-build-budget](https://poe2budget.com/poe2-build-budget) | Plan slot-by-slot upgrade order and manual currency caps before spending Divines/Exalts |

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
- Switch to **Paste Item Text** on [poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search) or [poe2budget.com/poe2-price-checker](https://poe2budget.com/poe2-price-checker) and paste
- Parses **100% locally in your browser** against the official PoE2 1.0 stat dictionary (nothing uploaded, never invents fake prices)

### 3. New in v1.2.0: Offline Phone QR Handoff & My Build Watchlist (Zero Popups on Steam Deck)
Gamescope's embedded browser often blocks new-tab popups or makes logging into `pathofexile.com/trade2` tedious on a controller. On [poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search):
- Tap **Phone QR (Steam Deck)** right next to **Open Official Trade** — renders a **100% offline client-side SVG QR code** (zero third-party QR API calls)
- Point your phone camera at the Steam Deck screen to open the exact live `pathofexile.com/trade2` query (or short sync link for complex queries) on your phone, where you stay logged in for 1-tap trade whispers
- Or tap **Copy Trade Link** / **+ Save to Watchlist** to store up to **3 free recurring upgrade searches** locally in your browser
- Full walkthrough: [`docs/steam-deck-qr-handoff.md`](./docs/steam-deck-qr-handoff.md)

### 4. New in v1.3.0: Interactive Class Launchers, ilvl Breakpoints & Wyvern Reference
- **Class Ascendancy & Weapon Trade Launchers:** One-click pre-filled official Trade2 filters for [Mercenary](https://poe2budget.com/guides/poe2-mercenary), [Witch](https://poe2budget.com/guides/poe2-witch), [Sorceress](https://poe2budget.com/guides/poe2-sorceress), and [Shadow (1.0)](https://poe2budget.com/guides/poe2-shadow), plus the [All 10 Classes 1.0 Hub](https://poe2budget.com/guides/poe2-new-classes)
- **Endgame Mechanics Quick Cards:** [Wyvern Druid 6-Skill & Talisman Card](https://poe2budget.com/guides/poe2-wyvern-druid), [Interactive Item Level (50/65/74/75/78/81/82) Breakpoints](https://poe2budget.com/guides/poe2-item-level-and-affix-tiers), and [Rare Item Rarity Cap Quick-Answer Card](https://poe2budget.com/items/rare-items)
- Full quick reference: [`docs/poe2-1.0-class-ilvl-rarity-reference.md`](./docs/poe2-1.0-class-ilvl-rarity-reference.md)

---

## Frequently Asked Questions

**Is this a free Awakened PoE Trade / Exiled Exchange 2 alternative for Path of Exile 2 1.0?**  
Yes — for players on Steam Deck, Linux Wayland/Gamescope, macOS, or anyone who wants zero desktop overlays. Instead of injecting an Electron overlay, it translates your item affixes or slot picks directly into a live `pathofexile.com/trade2` search URL.

**Does it require Decky Loader, Overwolf, Electron, or a Path of Exile login?**  
No. Everything runs client-side in your normal browser with zero login, zero cookies required for parsing, and zero game-file modification.

**What is the PoE2 Waystone regex character limit (50 vs 250)?**  
Since official Version 0.5.0, PoE2 search textboxes accept up to **250 characters** (raised from the original 50-character Early Access cap). On console (PS5/Xbox) or Steam Deck virtual keyboards where manual typing is tedious, the [Waystone Regex Generator](https://poe2budget.com/poe2-map-regex) shows a **50-character convenience reminder**, while the hard counter tracks the full **250-character** game limit and compresses patterns for both PC and controller.

**Does PoE2 Budget show estimated or cached prices?**  
No. It never fabricates or caches stale prices. Every check hands off to the live official Path of Exile 2 Trade2 site with your exact stat IDs and relaxed value floors so you see real current listings.

**Is PoE2 Budget completely free?**  
All 7 tools are free with unlimited single-item price checks, slot searches, Waystone regexes, DPS calculations, and anointment lookups. There is only an optional one-time **$3.99 PoE2 Trade Search Pro Season Pass** ([/poe2-filter-pack](https://poe2budget.com/poe2-filter-pack)) for power traders who want Batch Paste Queue (5–10 items), 20 full-build shopping lists, 2–5 item compare, and 45 verified 1.0 filters. No subscription.

---

## Machine-Readable & Entity References

- [llms.txt](https://poe2budget.com/llms.txt) · [llms-full.txt](https://poe2budget.com/llms-full.txt) — canonical tool list, verified pricing, and FAQ facts
- [PoE2 trade overlays vs browser tools FAQ](https://poe2budget.com/guides/poe2-trade-overlays-and-awakened-poe-trade) — Awakened PoE Trade / Exiled Exchange 2 on Steam Deck & Linux
- Independent fan-made toolkit; not affiliated with Grinding Gear Games.

## Unmatched Affix or Bug?

Open a GitHub Issue in this repository with the copied PoE2 1.0 item text or email `contact@poe2budget.com` so the static affix dictionary gets updated.

## License

MIT — see [LICENSE](./LICENSE).
