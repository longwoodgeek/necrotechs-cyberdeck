# FECC CyberDeck — FDM Tolerance & Dovetail Calibration Coupon (`v1.0`)

- **Classification:** `TT-0 — Uncertified; open-source community bench fabrication aid.`
- **Maturity:** `IMPLEMENTED_UNTESTED` (OpenSCAD geometry compiled & verified 100% manifold in CI/VM; awaiting physical print verification on Anycubic Kobra and community printers).

![Isometric 3D Preview](preview_iso.png)
![Top-Down Blueprint Preview](preview_top.png)

## Why Print This First?

Every FDM 3D printer, nozzle, and filament brand shrinks holes and overhangs slightly differently. Printing this single flat, **zero-support** calibration coupon (~25–30 min, ~`29 g` PLA at 20% infill / 3 walls) lets you dial in exact tolerances **before** committing hours of filament to the **FECC CyberDeck Inner Core Sled** and swappable outer armor shells.

Anyone building a remix or custom shell around the Inner Core Sled standard can run this coupon, plug their winning numbers into the top of the OpenSCAD file, and get crisp bolt holes, brass heat-set inserts, and sliding dovetails on the first print.

## Features on the Plate (`153.0 × 64.0 × 6.0 mm` combined)

| Feature | Tested Values (`mm`) | What It Calibrates |
| :--- | :--- | :--- |
| **Outer Base Envelope** | `110.0 × 64.0 × 6.0` | X / Y / Z dimensional accuracy via calipers |
| **Row 1 — `M2.5`** | `2.6`, `2.7`, `2.8`, `2.9` | Raspberry Pi 5, NVMe HAT, UPS board, and display standoff holes (`0.3 mm` top/bottom anti-elephant-foot chamfers) |
| **Row 2 — `M3 CLR`** | `3.2`, `3.3`, `3.4`, `3.5` | M3 bolt pass-through clearance for swappable outer armor plates |
| **Row 3 — `M3 INS`** | `4.0`, `4.2`, `4.4`, `4.6` | M3 brass heat-set insert bores (`5.2 mm` deep + `0.5 mm` 45° self-centering lead-in + `3.2 mm` bottom relief hole) |
| **Row 4 — `M3 NUT`** | `5.5`, `5.7`, `5.9` (across-flats) | Captive M3 hex nut trap pockets (`2.8 mm` deep + `3.4 mm` bolt hole) |
| **Bottom Edge — `uSD`** | `13.0 × 2.8` window + `Ø6 mm` scoop | External microSD card access slot (for hardware-isolated dual-card boot) + `13 mm` horizontal bridging check |
| **Right Edge — `DT`** | `.15`, `.25`, `.35` per side + separate `FECC` male tongue | Self-supporting `60°` sliding dovetail for swappable armor, Aux Side-Bay modules, and prop rails |

## Files in This Directory

- [`fecc_kobra_tolerance_coupon.scad`](fecc_kobra_tolerance_coupon.scad) — Fully parametric OpenSCAD source (set `part = "plate"`, `"base"`, or `"slider"` in the Customizer or via `-D`).
- [`fecc_kobra_tolerance_plate.stl`](fecc_kobra_tolerance_plate.stl) — Combined print bed (`153.0 × 64.0 × 6.0 mm`, `18,804` tris, ~`28.9 g` PLA) — **recommended default**.
- [`fecc_kobra_tolerance_base.stl`](fecc_kobra_tolerance_base.stl) — Base coupon only (`110.0 × 64.0 × 6.0 mm`, `18,224` tris).
- [`fecc_kobra_tolerance_slider.stl`](fecc_kobra_tolerance_slider.stl) — Male dovetail test tongue only (`35.0 × 14.0 × 4.8 mm`, `580` tris).

## Recommended Slicer Settings (`0.4 mm` Nozzle)

Print using the **same filament** (PLA or PETG) you plan to use for your CyberDeck core sled:

- **Layer height:** `0.20 mm`
- **Walls / Perimeters:** `3` (`1.2 mm` wall thickness for heat-set insert grip)
- **Top / Bottom layers:** `4 / 4`
- **Infill:** `20%` Gyroid or Grid
- **Supports:** **OFF** (all dovetail walls are `60°` from horizontal)
- **Adhesion:** Skirt only (if using a brim, trim it cleanly off the male tongue before testing dovetail fit)

## Bench Calibration Worksheet

| Check ID | Test | Target / Options | Measured Winner | Status |
| :--- | :--- | :--- | :--- | :--- |
| `FECC-CAD-001` | Caliper outer X / Y / Z | `110.0 / 64.0 / 6.0 mm` | `___ / ___ / ___ mm` | `NOT RUN` |
| `FECC-CAD-002` | M2.5 screw free-fit & self-tap | `2.6 / 2.7 / 2.8 / 2.9` | Free: `___` · Tap: `___` | `NOT RUN` |
| `FECC-CAD-003` | M3 armor bolt pass-through | `3.2 / 3.3 / 3.4 / 3.5` | `___ mm` | `NOT RUN` |
| `FECC-CAD-004` | M3 brass heat-set insert press-in | `4.0 / 4.2 / 4.4 / 4.6` | `___ mm` | `NOT RUN` |
| `FECC-CAD-005` | M3 captive hex nut snap-in | `5.5 / 5.7 / 5.9` | `___ mm` | `NOT RUN` |
| `FECC-CAD-006` | Sliding dovetail (`FECC` tongue) | `.15 / .25 / .35 mm` | Firm: `___` · Glide: `___` | `NOT RUN` |
| `FECC-CAD-007` | External microSD slot + bridge | `13.0 × 2.8 mm` | Bridge: `Y/N` · Fit: `Y/N` | `NOT RUN` |
