# Steam Deck & Linux Phone QR Handoff + Rune Socket Calculator Guide (PoE2 1.0)

This guide explains two zero-install workflows built specifically for **Path of Exile 2 (1.0)** players on **Steam Deck (SteamOS / Gamescope)**, **Linux (Wayland)**, and **console** who cannot reliably run Windows overlays like Awakened PoE Trade or Exiled Exchange 2.

---

## 1. Why Phone QR Handoff Beats Opening Trade Inside Gamescope

When playing Path of Exile 2 in **SteamOS Gaming Mode**:
- Switching to a desktop browser or logging into `pathofexile.com/trade2` inside Gamescope often loses sessions or blocks popup tabs.
- Typing affix names with the on-screen keyboard slows down mapping.

### 3-Step Offline QR Handoff Workflow
1. Open **[poe2budget.com/poe2-trade-search](https://poe2budget.com/poe2-trade-search)** in your Steam Deck browser tab (or via `install-deck-shortcut.sh`).
2. Use **Build by Slot (No Paste)** or tap one of the **1-Click Quick Start** presets (`Boots · 30% MS + Res`, `Weapon · High pDPS`, `Amulet · +Skills / Spirit`, `Ring · Dual Res + Life`, `T15 Waystone · Safe Mods`).
3. Tap **Phone QR (Steam Deck)** beside **Open Official Trade**:
   - Generates a **100% offline ISO/IEC 18004 SVG QR code** locally in JavaScript (zero external QR API requests, zero tracking).
   - Scan with your iOS or Android camera to open the live `pathofexile.com/trade2` search on your phone — where you are already logged in to whisper sellers.
   - For very long queries (>900 chars), it automatically encodes a compact sync link (`Open on phone camera → tap official trade`) so scanning stays instant even on a 7-inch Deck screen.

### Saving Recurring Upgrade Searches (My Build Watchlist)
- Tap **+ Save to Watchlist** on any configured slot to bookmark up to **3 free recurring trade searches** locally (`localStorage`, no account required).
- Tap **Load** to tweak thresholds or **Trade ↗** to re-check current listings mid-league.

---

## 2. Comparing Iron Runes vs Soul Cores Before Socketing

Socketing the wrong Rune or Soul Core into a 2- or 3-socket endgame weapon wastes currency. Use the interactive socket calculator at **[poe2budget.com/poe2-runes-and-soul-cores](https://poe2budget.com/poe2-runes-and-soul-cores)**:
- Powered by **319 verified `ModRunes.lua` entries** (zero fabricated stats or fake prices).
- Supports **Martial Weapon**, **Caster Weapon**, **Armour**, and **Shield** across **1, 2, or 3 sockets**.
- Enter your weapon's base min/max damage and existing local `% Increased Physical Damage` to see exact stacked **pDPS / eDPS delta** for `Iron Rune` / `Greater Iron Rune` / `Perfect Iron Rune` vs elemental runes and Soul Cores (automatically enforcing the **Soul Core `Limit 1`** cap).

---

## Related Zero-Install PoE2 1.0 Tools

- [Official Trade Search Filter Builder](https://poe2budget.com/poe2-trade-search)
- [Waystone & Map Regex Generator (50-char limit guard)](https://poe2budget.com/poe2-map-regex)
- [Weapon DPS Calculator](https://poe2budget.com/poe2-dps-calculator)
- [Amulet Anointment & Reverse Liquid Emotion Finder](https://poe2budget.com/poe2-anointment-list)
- [Item Affix Reader & Price Checker](https://poe2budget.com/poe2-price-checker)
- [Build Gear Budget Planner](https://poe2budget.com/poe2-build-budget)
- [Steam Deck & Linux Zero-Overlay Guide](https://poe2budget.com/guides/how-to-search-poe2-trade)
