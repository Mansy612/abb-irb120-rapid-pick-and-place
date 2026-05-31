# ABB IRB 120 Industrial Robot — RAPID Pick-and-Place Programming

Programmed an **ABB IRB 120** 6-axis industrial manipulator in **RAPID** to autonomously pick and place 20 coloured pegs across two pallets, forming target letter patterns. Developed during Year 2 of BEng Mechatronics Engineering, this project covers motion sequencing, tool-frame offsets, gripper I/O control, and iterative calibration on real industrial hardware.

---

## Project Overview

The ABB IRB 120 was used in a controlled lab environment with a physical peg-board setup. The task required placing 20 coloured pegs in specific spatial positions to form the letters **"LI"** across two pallets. The program sequences precise MoveL commands with 3D Offs() adjustments, dual velocity profiles, and pneumatic gripper control via digital outputs.

---

## RAPID Code Overview

**File:** `rapid-code/MainModule.mod`

### Key RAPID constructs used:

| Construct | Purpose |
|-----------|---------|
| `MoveL` | Linear joint motion to target robtargets |
| `Offs(target, x, y, z)` | 3D offset from named positions (±25 mm to ±150 mm) |
| `Set DO16_GRIPPER_ON` | Activate pneumatic gripper (close) |
| `Reset DO16_GRIPPER_ON` | Deactivate pneumatic gripper (open) |
| `v1000` | High-speed transit velocity (1 000 mm/s) |
| `v500` | Reduced approach/release velocity (500 mm/s) |
| `fine` | Zero-tolerance zone (exact stop) |
| `tool0` | TCP at robot flange |

### Motion sequence (per peg cycle):
```rapid
! Approach above pick position
MoveL Offs(firstpickup, 0, 0, 100), v1000, fine, tool0;
! Descend to pick
MoveL firstpickup, v500, fine, tool0;
! Close gripper
Set DO16_GRIPPER_ON;
WaitTime 0.3;
! Lift
MoveL Offs(firstpickup, 0, 0, 100), v1000, fine, tool0;
! Move to place position (with calculated Offs)
MoveL Offs(release, -30, 0, 0), v1000, fine, tool0;
MoveL release, v500, fine, tool0;
! Open gripper
Reset DO16_GRIPPER_ON;
```

---

## Calibration & Error Correction

Initial trials showed misalignment due to:
- TCP drift over the 20-peg sequence
- Gripper closing before full descent (timing offset)
- Pallet coordinate reference drift

**Corrections applied:**
- Iterative Offs() adjustment (±5–15 mm increments) for each peg position
- WaitTime inserted after gripper commands (0.3–0.5 s settling)
- Re-teach of reference robtargets midway through program

---

## Technologies Used

| Component | Technology |
|-----------|-----------|
| Robot | ABB IRB 120 (6-axis, 3 kg payload) |
| Controller | ABB IRC5 |
| Language | RAPID |
| Motion | MoveL (linear interpolation) |
| I/O | DO16_GRIPPER_ON (digital output) |
| Gripper | Pneumatic (2-state: open/close) |
| Velocities | v1000 (transit), v500 (approach) |

---

## Repository Structure

```
abb-irb120-rapid-pick-and-place/
├── rapid-code/
│   └── MainModule.mod          # Full RAPID program (pick-and-place routine)
└── docs/
    └── TP066064 Robotics Report.pdf   # Technical report with photos and analysis
```

> **Note:** The robot demonstration video (164 MB) exceeds GitHub's file size limit and is not included in this repository.

---

## Running on ABB Hardware

1. Connect to the IRC5 controller via RobotStudio or the teach pendant.
2. Load `rapid-code/MainModule.mod` into the RAPID editor.
3. Verify robtarget positions match your physical peg-board setup (re-teach if needed).
4. Set the tool data and work object to match your installation.
5. Run in Manual mode first at low speed (25%) to verify positions, then switch to Auto mode.

> **Safety:** Always ensure the robot's working envelope is clear before running. The program uses fine-zone stops — verify gripper timing before full-speed operation.

---

## My Role

- Wrote the complete RAPID pick-and-place program from scratch
- Calibrated all 20 peg positions via iterative Offs() tuning
- Diagnosed and resolved TCP drift and gripper timing errors
- Executed the full 20-peg sequence successfully on the physical ABB IRB 120

---

## Academic Context

**Module:** Robotics — Year 2  
**Institution:** Asia Pacific University (APU), Malaysia  
**Programme:** BEng (Hons) Mechatronics Engineering  
**Student ID:** TP066064
