# FECC CyberDeck — Cosplay / Prop UI Packs & Modular Shell Concept

- **Date:** 2026-12-24
- **Status:** `PROPOSED` (Public entertainment / cosplay frontend & modular 3D-printed shell specification; strictly isolated from real operational FECC/SentinelLink software).
- **Target Hardware:** Dual-screen Raspberry Pi 5 wrist-mountable clamshell CyberDeck (`5"` 1024×600 Upper + `2.4"` 320×240 Lower + USB-C RP2040 USB HID 4×4 keypad `S1–S16`), plus optional inspection monocle and side-rail prop attachments.

---

## 1. Hardware-Enforced Safety Firewall (Physically Separate SD Card — `DECIDED`)

Even though Real Mode and Cosplay Mode run on the exact same physical CyberDeck and share the exact same `S1–S16` RP2040 USB HID keypad bindings, isolation is enforced **at the hardware boot-media level**, not merely in software:

1. **Separate Removable Cosplay microSD Card (`BOOT_ORDER=0xf461`):**
   - **No SD card inserted** → Raspberry Pi 5 boots **Real FECC** from the internal NVMe SSD.
   - **Cosplay microSD card inserted** → Pi 5 boots the standalone **Cosplay OS** from SD.
2. **Kernel-Level NVMe & Radio Isolation (`dtparam=pciex1=off`):**
   - The Cosplay SD card's `/boot/firmware/config.txt` disables PCIe (`dtparam=pciex1=off`) so the Real FECC NVMe SSD is not even enumerated by Linux while booted into Cosplay Mode, and omits all LoRa/radio transmit overlays.
   - Zero operational software (SentinelLink, RadNet, Reticulum), incident databases, or operator keys exist on the Cosplay SD card — making accidental transmissions or log writes on a convention floor physically impossible.
3. **Read-Only Real Local Sensors Allowed:** Cosplay skins may read harmless local Pi telemetry (actual battery %, CPU temperature, local clock, ambient BME280 temperature/humidity, or live USB camera preview) and style them in-universe so the prop feels genuinely alive.
4. **Clear Physical Transition (`S16`):** Pressing `S16` (`HELP` in Real Mode) while on the Cosplay SD never pretends to transmit an emergency request; it displays `COSPLAY SD ACTIVE — RADIO TX LOCKED` (power off and remove SD card to boot Real FECC).
5. **Convention Prop Safety:** Any wearable prop attachments (such as an Omni-Blade or dummy jack cable) must use blunt, rounded, lightweight materials compliant with venue prop policies.

---

## 2. Modular 3D-Printed Architecture: One Inner Core + Swappable Shells

Rather than transplanting the Raspberry Pi 5, NVMe HAT, two displays, and ribbon cables into a brand-new enclosure for every cosplay, the recommended CAD approach splits the enclosure into two layers:

1. **Permanent Inner Core ("Electronics Sled"):** Holds the Pi 5 stack, 5" & 2.4" displays, twin barrel hinge, RP2040 keypad module, and internal cables permanently, with brass heat-set inserts (`M2.5` or `M3`) around the perimeter — plus a **clean external microSD access slot (or flip hatch)** so the Cosplay SD card can be swapped without disassembling the deck.
2. **Swappable Outer Armor Skins:** Quick-change cosmetic lid covers, lower bezel shrouds, corner bumpers, and side-rail prop attachments printed in theme-matched filaments — swapping from Real FECC to any cosplay in ~2 minutes without flexing ribbon cables.

### Suggested Filament & Shell Colorways

| Theme | Outer Armor Filament | Trim / Bumper Filament | Signature Prop Add-On |
|---|---|---|---|
| **Real FECC** | Dark Matte Slate Teal PETG | Matte Charcoal Black TPU/PETG | Removable side battery / expansion bay |
| **Cyberpunk 2020 / 2077 Netrunner** | Matte Carbon Black PLA/PETG | Arasaka Crimson + Cyber-Yellow (`#FCEE0A`) | Coiled braided dummy "personal link" jack cable |
| **Fallout Pip-Boy** | Olive Drab / Weathered Steel Grey | Antique Brass / Gunmetal | Decorative rotary dial greeblie + wrist straps |
| **Adeptus Mechanicus** | Forge Crimson / Dark Oxide Red | Silk Antique Brass + Matte Black | Embossed cog lid badge + removable wax purity seal |
| **Mass Effect Omni-Tool** | Dark Charcoal PETG | Translucent Neon-Orange PETG | Side-rail translucent orange Omni-Blade (optional `GP10` LED) |
| **Star Trek Tricorder** *(Future)* | Matte Gunmetal Grey | Silk Silver + Matte Black | Top sensor hood trim |
| **Aliens Motion Tracker** *(Future)* | Olive Drab + Gunmetal | Hazard Yellow/Black stripes | Front sensor grill shroud |

---

## 3. Shared Keypad Mapping Across All Cosplay Packs (`S1–S16`)

Because the RP2040 keypad emits fixed USB HID keycodes, thumb muscle memory stays identical across every theme pack:

| Keypad (`S1–S16`) | HID Key | Cyberpunk Netrunner | Fallout (Pip-Boy) | Adeptus Mechanicus | Mass Effect (Omni-Tool) |
|---|---|---|---|---|---|
| `S1` (`1`) | `1` | `BREACH` (Hex Matrix) | `STAT` | `NOOSPHERE` | `STATUS` |
| `S2` (`2`) | `2` | `DAEMONS` (Quickhacks) | `INV` | `LITANIES` | `OMNI-BLADE` |
| `S3` (`3`) | `3` | `NETMAP` (ICE Nodes) | `DATA` | `AUSPEX` (Cam) | `SCANNER` (Cam) |
| `S5` (`4`) | `4` | `DECK` (Cyberware) | `MAP` | `CANT` (Binary) | `CODEX` |
| `S6` (`5`) | `5` | `SHARDS` (Logs) | `RADIO` | `DIAG` (Spirit) | `COMMS` (Sim) |
| `S4 / S8` | `UP / DN` | Move hex / list cursor | Scroll list | Scroll litanies | Cycle entry |
| `S11` | `SPACE` | Toggle Arasaka / 2077 Yellow | Toggle Green / Amber | Freeze Auspex | Deploy / Retract Blade LED |
| `S12` | `ENTER` | Pick hex cell / Upload | Equip / Tune / Use | Appease / Execute | Activate / Scan |
| `S13 / S14 / S15` | `H / BS / ESC` | Reset / Back / Jack Out | Top / Back / Cancel | Top / Back / Purge | Top / Back / Cancel |
| `S16` | `F1` | Prop Lock / Exit to Real | Prop Lock / Exit to Real | Prop Lock / Exit to Real | Prop Lock / Exit to Real |

---

## 4. Cosplay Theme Packs

### Pack 1 — Cyberpunk 2020 / 2077 Netrunner (`ARASAKA / 2023 SLAB DECK`)
- **Hardware synergy:** Mirrors the chunky industrial cyberdecks from *Cyberpunk 2020* and the 2023 Arasaka Tower sequence (Johnny Silverhand / Spider Murphy era) — physical `S1–S16` keys feel built for punching hex sequences, paired with a dummy coiled braided "personal link" cable plugged into the side port.
- **Visual tokens:**
  - **Arasaka / 2023 Mode:** Deep obsidian (`#0D0507`), Arasaka Crimson (`#FF2A4B`), and Ice Cyan (`#38F6FF`).
  - **2077 Night City Toggle (`S11`):** High-voltage Cyber-Yellow (`#FCEE0A`) + Neon Cyan (`#00F0FF`) on dark gunmetal (`#090B10`).
- **Dual-screen split:**
  - **5" Upper:** Interactive **4×4 Breach Protocol hex matrix** (`1C`, `55`, `BD`, `E9`, `7A`) alternating active Row → Column selection to match target daemon sequences (`ICEPICK`, `PING`, `OPTICS REBOOT`), plus `DAEMONS`, `NETMAP`, `DECK` (real Pi CPU temp as RAM/Heat!), and `SHARDS`.
  - **2.4" Lower:** Buffer slots + live daemon trigger pad (`[PICK HEX]`, `[UPLOAD DAEMON]`, `[RESET MATRIX]`, `[JACK OUT]`).

### Pack 2 — Fallout (`PIP-BOY 3000-FECC`)
- **Hardware synergy:** The wrist-mounted dual-screen clamshell naturally mirrors a ruggedized wrist Pip-Boy.
- **Visual tokens:**
  - Classic Vault Phosphor Green (`#1AFF80` on `#04140B`) with one-key (`S11`) toggle to **New Vegas Amber** (`#FFB000` on `#140D04`), subtle CRT scanlines, crisp monospace header tabs (`STAT · INV · DATA · MAP · RADIO`).
- **Dual-screen split:**
  - **5" Upper:** Active tab view (`STAT` showing real Pi battery % as Core Charge, CPU temp, simulated RADS/AP; `RADIO` tuner with frequency bar).
  - **2.4" Lower:** Big tactile vault-style controls (`[USE STIMPAK / TUNE]`, `[GREEN / AMBER]`).

### Pack 3 — Adeptus Mechanicus (`NOOSPHERE DATA-SLATE / COGITATOR`)
- **Hardware synergy:** Pairs directly with the crimson-and-brass **Inspection Monocle** as a Tech-Priest augmetic ocular + wrist/belt data-slate.
- **Visual tokens:**
  - Deep Forge Crimson (`#C81E2B`), Aged Brass (`#D4A44C`), Sacred Amber (`#F59E0B`), Parchment Ink (`#F3E5AB`) over dark obsidian (`#0D0708`), framed with cog-tooth dividers and `++` liturgical brackets.
- **Dual-screen split:**
  - **5" Upper:** `NOOSPHERE` (Machine Spirit harmony driven by real Pi temp/battery), `LITANIES` (scrollable Canticles of Maintenance & Debouncing), `AUSPEX` (live/demo camera reticle styled as an augmetic scanner), `CANT` (Binary Cant / Lingua-Technis), `DIAG` (Cogitator subsystems).
  - **2.4" Lower:** Two-step liturgical confirmations (`++ APPEASE MACHINE SPIRIT? ++` with `[APPEASE]` / `[PURGE]`).

### Pack 4 — Mass Effect (`SYSTEMS ALLIANCE OMNI-TOOL`)
- **Hardware synergy:** Wrist-mounted clamshell with a **detachable translucent orange Omni-Blade prop** mounted to the clamshell's side expansion rail.
- **Visual tokens:**
  - Holographic Burnt Orange (`#FF7A00`), Radiant Gold (`#FFB84D`), Crisp Warm White (`#FFF3E0`) over deep translucent-style dark glass (`#120802`).
- **Dual-screen split:**
  - **5" Upper:** `STATUS` (Kinetic Barrier %, Thermal Clip / Pi CPU temp, Medi-Gel & Omni-Gel reserves), `OMNI-BLADE` (interactive deploy/retract schematic + LED drive status), `SCANNER` (holographic target/anomaly scan reticle), `CODEX` (in-universe field entries), `COMMS` (simulated QEC/Vidcom — explicitly `PROP / NO-TX`).
  - **2.4" Lower:** Holographic orange command tiles (`[DEPLOY OMNI-BLADE]`, `[RUN SCAN]`, `[RETRACT]`).
- **Optional Omni-Blade Hardware Hook (`PROPOSED`):**
  - A blunt, convention-safe translucent orange acrylic or clear-orange PETG blade slides onto the side expansion rail.
  - Because the USB-C RP2040 Pico only uses `GP2–GP9` for the 4×4 keypad matrix, spare pins (`GP10` / `GP11`) are free to drive a MOSFET/LED strip (or NeoPixel jewel) at the blade base so pressing `S11` / `[DEPLOY OMNI-BLADE]` illuminates the blade in sync with the HUD. *(Power budget and current limiting to be verified on the bench before wiring.)*

---

## 5. Implementation Roadmap (`PROPOSED`)
1. Validate theme layouts, Breach Protocol flow, and `S1–S16` ergonomics in the interactive Bench Simulator (`SIMULATED`).
2. Complete RP2040 USB HID keypad soldering and 16-switch bring-up.
3. Measure and print the permanent **Inner Core Sled** first; then design snap-on **Outer Armor Skins** (starting with **Adeptus Mechanicus** crimson/brass shell) using shared mounting holes.
4. Implement a clean Pygame theme interface (`BaseDeckTheme` + `RealFeccApp` vs. isolated `CosplayDeckApp` with pluggable `cyberpunk`, `fallout`, `admech`, and `omnitool` packs).
