---
car: "Alfa Romeo GTA 1300 Junior 1972"
game: "ACR"
save_ids: ["AlfaRomeoGTA1300"]
---

# Alfa Romeo GTA 1300 Junior 1972 — suspension numbers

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
| **F**, the force each spring carries at rest | 5410 N | 1950 N |
| Ride height gained per `0.001` of ring | 2.8 mm | 1.0 mm |
| Room before the bump stop, at the design height | 86 mm | 80 mm |
| Room before the droop stop, at the design height | 36 mm | 50 mm |
| Wheel travel between the two stops (fixed) | 122 mm | 130 mm |
| Bump stop / droop stop | a rubber block / a rubber block | a rubber block / a strap |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

This car has no `Spring Stiffness` setting. Its springs are fixed: front 25.8 kN/m at the wheel, 1.81 Hz; rear 25.5 kN/m at the wheel, 1.81 Hz.
It has no `Adjuster Ring` setting either: its ride height cannot be changed.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 11 mm below | 76 / 49 mm | 4 mm below | 76 / 54 mm |
| Gravel · Balanced | 11 mm below | 76 / 49 mm | 4 mm below | 76 / 54 mm |

### The bump stops

- Front: on its bump stop the corner goes from 19 kN/m to about 35 kN/m within 5 mm, and about 45 kN/m at 10 mm. From the design height a wheel reaches it with about 1900 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 18 kN/m to about 25 kN/m within 5 mm, and about 35 kN/m at 10 mm. From the design height a wheel reaches it with about 1650 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.6° more negative | 0.05° toe-out | no change | no change |
| 20 mm higher | 0.2° more negative | no change | no change | no change |
| 10 mm higher | 0.1° more negative | no change | no change | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | no change | no change | no change | no change |
| 20 mm lower | no change | 0.06° toe-out | no change | no change |

- `Toe Front`: `0.0001` = 0.04° per wheel. The whole range, ±`0.01`, is ±3.64°. Positive = toe-in.
- The car has no `Camber Rear` setting: the rear wheels have 0.0° at the design height.
- The rear is a live axle: both wheels sit on one beam, so camber and toe do not change when the car is raised or lowered, and they have no setting.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: no setting. The car's own bar adds 9.0 kN/m to the spring's 25.8.
- Rear: no setting. The car's own bar adds 0.0 kN/m to the spring's 25.5.

### Weight

In a stage the car weighs about 922 kg in all: 677 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
