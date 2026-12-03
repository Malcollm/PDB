# ARCHIVED: 18 V buck (Jetson Orin rail)

**This sheet is not part of the Rev 2 board.** It was removed from the Rev 2
schematic on 2026-12-02 and is kept here for reference only.

| | |
|---|---|
| File | `18V_Buck.kicad_sch` (was `KiCad/Rev2/18V_Buck.kicad_sch`, page 10) |
| Last revision in the project | commit `9fc89c3` |
| Function | 48 V to 18 V synchronous buck for the Jetson Orin |
| Reason for removal | The compute is now powered directly from the 48 V bus through `Compute_Out` |

## What the circuit is

- Controller: LM5148RGYR (U1001), 461 kHz (RT 47k)
- Inductor: 10 µH Coilank AAPS0880M100F (L1001)
- FETs: BSC146N10LS5 high side (Q1001), BSC070N10LS5ATMA1 low side (Q1002)
- Current-sense shunt: 8 mΩ (R1005)
- Feedback: 215k / 10k, giving 18.0 V
- Compensation: 9.76k, 2.2 nF, 68 pF
- Output: 3 × 22 µF 35 V + 100 nF, SMCJ20A TVS, XT30 connector (J1001)
- VCCX was fed from the +5 V rail
- Reference designators 1001–1099

Open notes that were on the sheet when it was archived: "~49% ripple (fix)"
and "Make sure ~8uF each at 18V DC Bias".

## What was removed from the root sheet with it

- The `18V_Buck` sheet block and its `48V_FUSE` feed wire
- Net tie NT107 with its PGND and AGND11 symbols (AGND11 was this buck's analog ground)

## To put it back

1. Copy `18V_Buck.kicad_sch` back into `KiCad/Rev2/`.
2. In the root sheet, add a hierarchical sheet pointing at it and wire its
   `48V_FUSE` pin to the 48V_FUSE trunk.
3. Add a net tie between PGND and AGND11 on the root sheet.
4. Delete the "ARCHIVED" text line at the top of the sheet.
