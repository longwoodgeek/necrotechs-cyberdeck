# FECC CyberDeck — Cosplay / Prop UI Packs (Design Concept)

- **Date:** 2026-12-24
- **Status:** `PROPOSED` (Entertainment / Cosplay frontend specification; strictly isolated from real operational FECC/SentinelLink software).
- **Target Hardware:** Dual-screen Raspberry Pi 5 wrist-mountable clamshell CyberDeck (`5"` 1024×600 Upper + `2.4"` 320×240 Lower + RP2040 USB HID 4×4 keypad `S1–S16`), plus optional inspection monocle and side-rail prop attachments.

---

## 1. Hard Safety Firewall (Real Mode vs. Cosplay Mode)

Even though Real Mode and Cosplay Mode run on the exact same physical CyberDeck and share the exact same `S1–S16` RP2040 USB HID keypad bindings, they are **completely separate software entrypoints**:

1. **Zero Radio TX / Zero Operational Writes:** Cosplay Mode launches with LoRa/radio transmit disabled and zero write access to real incident databases or message queues. Button presses on a convention floor can never transmit live packets or pollute real logs.
2. **Read-Only Real Local Sensors Allowed:** Cosplay skins may read harmless local Pi telemetry (actual battery %, CPU temperature, local clock, ambient BME280 temperature/humidity, or live USB camera preview) and style them in-universe so the prop feels genuinely alive.
3. **Clear Escape Hatch (`S16`):** Pressing `S16` (`HELP` in Real Mode) while in Cosplay Mode never pretends to transmit an emergency request; it displays `COSPLAY PROP MODE — RADIO TX LOCKED` with a deliberate action to exit into Real Mode if needed.
4. **Convention Prop Safety:** Any wearable prop attachments (such as an Omni-Blade) must use blunt, rounded, lightweight translucent acrylic or 3D-printed filament compliant with venue prop policies.

---

## 2. Shared Keypad Mapping Across All Cosplay Packs (`S1–S16`)

Because the RP2040 keypad emits fixed USB HID keycodes, thumb muscle memory stays identical across every theme pack:

| Keypad (`S1–S16`) | HID Key | Fallout (Pip-Boy) | Adeptus Mechanicus (Cogitator) | Mass Effect (Omni-Tool) |
|---|---|---|---|---|
| `S1` (`1`) | `1` | `STAT` | `NOOSPHERE` | `STATUS` |
| `S2` (`2`) | `2` | `INV` | `LITANIES` | `OMNI-BLADE` |
| `S3` (`3`) | `3` | `DATA` | `AUSPEX` (Cam) | `SCANNER` (Cam) |
| `S5` (`4`) | `4` | `MAP` | `CANT` (Binary) | `CODEX` |
| `S6` (`5`) | `5` | `RADIO` | `DIAG` (Spirit) | `COMMS` (Sim) |
| `S4 / S8` | `UP / DN` | Scroll list | Scroll litanies | Cycle entry |
| `S11` | `SPACE` | Toggle Green / Amber | Freeze Auspex | Deploy / Retract Blade LED |
| `S12` | `ENTER` | Equip / Tune / Use | Appease / Execute | Activate / Scan |
| `S13 / S14 / S15` | `H / BS / ESC` | Top / Back / Cancel | Top / Back / Purge | Top / Back / Cancel |
| `S16` | `F1` | Prop Lock / Exit to Real | Prop Lock / Exit to Real | Prop Lock / Exit to Real |

---

## 3. Cosplay Theme Packs

### Pack 1 — Fallout (`PIP-BOY 3000-FECC`)
- **Hardware synergy:** The wrist-mounted dual-screen clamshell naturally mirrors a ruggedized wrist Pip-Boy.
- **Visual tokens:**
  - Classic Vault Phosphor Green (`#1AFF80` on `#04140B`) with one-key (`S11`) toggle to **New Vegas Amber** (`#FFB000` on `#140D04`), subtle CRT scanlines, crisp monospace header tabs (`STAT · INV · DATA · MAP · RADIO`).
- **Dual-screen split:**
  - **5" Upper:** Active tab view (e.g., `STAT` showing real Pi battery % as Core Charge, CPU temp, simulated RADS/AP; `RADIO` tuner with frequency bar).
  - **2.4" Lower:** Big tactile vault-style controls (`[TUNE STATION]`, `[USE STIMPAK]`, `[GREEN / AMBER]`, `[GEIGER AUDIO]`).
- **Optional audio:** Headphone jack / mini speaker clicks for Geiger counter or retro radio static loops.

### Pack 2 — Adeptus Mechanicus (`NOOSPHERE DATA-SLATE / COGITATOR`)
- **Hardware synergy:** Pairs directly with the crimson-and-brass **Inspection Monocle** as a Tech-Priest augmetic ocular + wrist/belt data-slate.
- **Visual tokens:**
  - Deep Forge Crimson (`#C81E2B`), Aged Brass (`#D4A44C`), Sacred Amber (`#F59E0B`), Parchment Ink (`#F3E5AB`) over dark obsidian (`#0D0708`), framed with cog-tooth dividers and `++` liturgical brackets.
- **Dual-screen split:**
  - **5" Upper:** `NOOSPHERE` (Machine Spirit harmony driven by real Pi temp/battery), `LITANIES` (scrollable Canticles of Maintenance & Debouncing), `AUSPEX` (live/demo camera reticle styled as an augmetic scanner), `CANT` (scrolling Binary Cant / Lingua-Technis), `DIAG` (Cogitator subsystems).
  - **2.4" Lower:** Two-step liturgical confirmations (`++ APPEASE MACHINE SPIRIT? ++` with `[APPEASE]` / `[PURGE]`).

### Pack 3 — Mass Effect (`SYSTEMS ALLIANCE OMNI-TOOL`)
- **Hardware synergy:** Wrist-mounted clamshell with a **detachable translucent orange Omni-Blade prop** mounted to the clamshell's side expansion rail.
- **Visual tokens:**
  - Holographic Burnt Orange (`#FF7A00`), Radiant Gold (`#FFB84D`), Crisp Warm White (`#FFF3E0`) over deep translucent-style dark glass (`#120802`), angled geometric HUD brackets, subtle holographic hex grid.
- **Dual-screen split:**
  - **5" Upper:** `STATUS` (Kinetic Barrier %, Thermal Clip / Pi CPU temp, Medi-Gel & Omni-Gel reserves), `OMNI-BLADE` (interactive deploy/retract schematic + LED drive status), `SCANNER` (holographic target/anomaly scan reticle), `CODEX` (in-universe field entries), `COMMS` (simulated QEC/Vidcom — explicitly `PROP / NO-TX`).
  - **2.4" Lower:** Holographic orange command tiles (`[DEPLOY OMNI-BLADE]`, `[RUN SCAN]`, `[BYPASS LOCK]`, `[RETRACT]`).
- **Optional Omni-Blade Hardware Hook (`PROPOSED`):**
  - A blunt, convention-safe translucent orange acrylic or clear-orange PETG blade slides onto the side expansion rail.
  - Because the USB-C RP2040 Pico only uses `GP2–GP9` for the 4×4 keypad matrix, spare pins (`GP10` / `GP11`) are free to drive a MOSFET/LED strip (or NeoPixel jewel) at the blade base so pressing `S11` / `[DEPLOY OMNI-BLADE]` illuminates the blade in sync with the HUD! *(Power budget and current limiting to be verified on the bench before wiring.)*

---

## 4. Implementation Roadmap (`PROPOSED`)
1. Validate theme layouts and `S1–S16` ergonomics in the interactive Bench Simulator (`SIMULATED`).
2. Complete RP2040 USB HID keypad soldering and 16-switch bring-up.
3. Implement a clean Pygame theme interface (`BaseDeckTheme` + `RealFeccApp` vs. isolated `CosplayDeckApp` with pluggable `fallout`, `admech`, and `omnitool` packs).
4. Test physical Omni-Blade side-rail mount and optional `GP10` LED trigger on the bench (never drawing unprotected current directly from an RP2040 GPIO pin).
