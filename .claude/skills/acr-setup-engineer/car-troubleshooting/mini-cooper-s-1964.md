---
car: "Mini Cooper S 1964"
game: "ACR"
save_ids: ["MiniCooperS1275"]
---

# Mini Cooper S 1964 — suspension numbers

Car-specific knowledge for this car: its suspension in numbers. They **take precedence over the
general base** (`setup-tuning-principles.md`) wherever the base gives only a rule or an estimate.
The user's own authored guidelines (global / surface / per-car) still win over this file.

Match this file to the car the same way `onboard-car.md` step 1 matches a bundled template
(→ *Matching a car name*).

## Suspension numbers

The per-car figures `setup-tuning-principles.md` → *Ride height and travel* asks for. **Worked
out from the game's own suspension geometry, data and code (ACR 0.7), not measured in the
running game.** The car's weight includes the crew allowance measured on the Lancia Stratos.

| | Front | Rear |
|---|---|---|
| **F**, the force each spring carries at rest | 11590 N | 6800 N |
| Ride height gained per `0.001` of ring | 5.1 mm | 5.1 mm |
| Room before the bump stop, at the design height | 22 mm | 52 mm |
| Room before the droop stop, at the design height | 51 mm | 55 mm |
| Wheel travel between the two stops (fixed) | 73 mm | 107 mm |
| Bump stop / droop stop | a rubber block / a rubber block | a rubber block / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

This car has no `Spring Stiffness` setting. Its springs are fixed: front 27.9 kN/m at the wheel, 1.76 Hz; rear 27.5 kN/m at the wheel, 2.25 Hz.
Only the ring moves the height: by the "ride height gained" figure above.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 28 mm below | 0 / 80 mm | 4 mm below | 48 / 59 mm |
| Gravel · Balanced | 9 mm below | 13 / 61 mm | at it | 52 / 55 mm |

- Tarmac · Balanced: the front rests on its bump stop (the rubber carries 3 % of that corner's weight).
- This follows from the car's weight alone. **It is not checked in the running game**: say so when you use it.

### The bump stops

- Front: on its bump stop the corner goes from 25 kN/m to about 40 kN/m within 5 mm, and about 45 kN/m at 10 mm. From the design height a wheel reaches it with about 550 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 22 kN/m to about 30 kN/m within 5 mm, and about 30 kN/m at 10 mm. From the design height a wheel reaches it with about 1250 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 1.4° less negative | 0.27° toe-in | no change | no change |
| 20 mm higher | 0.8° less negative | 0.12° toe-in | no change | no change |
| 10 mm higher | 0.4° less negative | 0.05° toe-in | no change | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.4° more negative | 0.04° toe-out | no change | no change |
| 20 mm lower | 0.9° more negative | 0.06° toe-out | no change | no change |

- `Toe Front`: `0.0001` = 0.04° per wheel. The whole range, ±`0.001`, is ±0.43°. Positive = toe-in.
- The car has no `Camber Front` setting: the front wheels have -1.5° at the design height.
- The car has no `Camber Rear` setting: the rear wheels have -0.5° at the design height.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `2500` (Tarmac default) adds 5.0 kN/m to the spring's 27.9. `5500` (the maximum) adds 11.0.
- Rear: `3500` (Tarmac default) adds 7.0 kN/m to the spring's 27.5. `4500` (the maximum) adds 9.0.

### Weight

In a stage the car weighs about 833 kg in all: 588 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
