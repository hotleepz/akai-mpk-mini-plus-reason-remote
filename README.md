# Akai MPK Mini Plus — Reason Studios Remote Map & Lua Codec

Custom **Remote Map** and **Lua Codec** for the **Akai MPK Mini Plus** in **Reason Studios** (tested on **Reason 14**, compatible with Reason 12 / 13 / 14).

Because Reason does not include native Remote support for the MPK Mini Plus out of the box, this repository provides a plug-and-play mapping using the keyboard's **default factory preset**.

---

## Features

* **Keyboard, Pitch Bend & Mod Wheel:** Full note and expression support across all instruments.
* **Drum Pads (Banks A & B):** Automatically triggers Pads 1–16 in **Kong Drum Designer** and Redrum.
* **Smooth Endless Encoders (Knobs K1–K8):** Properly decoded 7-bit relative (2's complement) MIDI messages on **CC 16–23** — no value jumps when switching presets or devices.
* **Transport & Instant Patch Browsing:**
  * `<<` (**CC 115**) / `>>` (**CC 116**): Previous / Next Patch on the currently selected device.
  * `Stop` (**CC 117**), `Play` (**CC 118**), `Record` (**CC 119**): Global DAW transport control.
* **Pre-mapped Reason Instruments:**
  * **Combinator** (Rotaries 1–8)
  * **Polytone** (Filter Freq/Reso, Amp ADSR, Layer Balance, Age)
  * **Monotone** (Filter Freq/Reso, Amp ADSR, Drive, Chorus)
  * **Parsec** (Cutoff A, Mod X/Y, Env 1, Balance, Reverb)
  * **Mimic** (Filter Freq/Reso, Amp ADSR, Start Pos, Pitch Semi)
  * **Europa** (Filter Freq/Reso, Amp ADSR, Osc 1 Shape, Master Volume)
  * **Thor** (Filter 1 Freq/Res, Amp ADSR, Rotaries 1–2)
  * **Objekt** (Macros 1–2, Modal Decay, Exciter Mix, Env, Delay, Reverb)
  * **Complex-1** (Filter Freq/Reso, ADSR, Comb Freq, Reverb)
  * **Friktion** (Bow Pressure/Position, Pluck Pos, String Decay, Hi Damp, Articulation, Reverb)
  * **Malström** (Filter A Freq/Res, Osc A ADSR, Index, Shaper)
  * **Kong Drum Designer** (Master FX, Bus FX, Drum 1 & 2 Tone/Pitch)

---

## Repository Structure

```text
├── Codecs/
│   └── Lua Codecs/
│       └── Akai/
│           ├── MPKminiPlus.lua
│           └── MPKminiPlus.luacodec
└── Maps/
    └── Akai/
        └── MPKminiPlus.remotemap
```

---

## Installation

### 1. Copy the Remote files

* **Windows:**
  Copy the `Codecs` and `Maps` folders into:
  ```text
  C:\ProgramData\Propellerhead Software\Remote\
  ```
  *(Note: `ProgramData` is a hidden folder by default on Windows. Paste the path directly into the File Explorer address bar).*

* **macOS:**
  Copy the `Codecs` and `Maps` folders into:
  ```text
  /Library/Application Support/Propellerhead Software/Remote/
  ```

### 2. Configure Reason

1. Make sure your **Akai MPK Mini Plus** is set to its **default Factory Preset** (Program 1) and plugged in via USB **before** launching Reason.
2. Open Reason and go to **Edit > Preferences > Control Surfaces** (or **Reason > Settings > Control Surfaces** on macOS).
3. Click **Add**, select **Akai** as the Manufacturer and **MPK mini Plus** as the Model.
4. Select your MPK Mini Plus MIDI input port and click **OK**.
5. *(Optional)* Uncheck the MPK Mini Plus under **Easy MIDI Inputs** to prevent duplicate MIDI notes.

---

## Knob Mapping Overview

| Control | MIDI CC (Factory) | General Synth Mapping |
| :--- | :--- | :--- |
| **Knob 1 (K1)** | CC 16 (Relative) | Filter Cutoff / Macro 1 |
| **Knob 2 (K2)** | CC 17 (Relative) | Filter Resonance / Macro 2 |
| **Knob 3 (K3)** | CC 18 (Relative) | Amp Attack |
| **Knob 4 (K4)** | CC 19 (Relative) | Amp Decay |
| **Knob 5 (K5)** | CC 20 (Relative) | Amp Sustain |
| **Knob 6 (K6)** | CC 21 (Relative) | Amp Release |
| **Knob 7 (K7)** | CC 22 (Relative) | Osc / Layer / Sample Start / FX 1 |
| **Knob 8 (K8)** | CC 23 (Relative) | Drive / Age / Pitch / FX 2 |
| **`<<` Button** | CC 115 | Previous Patch (Target Device) |
| **`>>` Button** | CC 116 | Next Patch (Target Device) |

---

## Contributing / Adding More Devices

Want to add support for another Reason device or Rack Extension?
1. Select the device in Reason's rack and go to **File > Export Device Remote Info...**
2. Copy the exact `Manufacturer`, `Model`, and parameter names from the exported `.txt` file into `MPKminiPlus.remotemap` (make sure to keep **Tab** separators).
3. Feel free to open a Pull Request!
