---
car: "Lancia Fulvia Coupé HF 1970"
game: "ACR"
save_ids: ["LanciaFulviaHF"]
---

# Lancia Fulvia Coupé HF 1970 — suspension numbers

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
| **F**, the force each spring carries at rest | 3970 N | 1510 N |
| Ride height gained per `0.001` of ring | 1.4 mm | 1.0 mm |
| Room before the bump stop, at the design height | 37 mm | 60 mm |
| Room before the droop stop, at the design height | 89 mm | 83 mm |
| Wheel travel between the two stops (fixed) | 126 mm | 144 mm |
| Bump stop / droop stop | a rubber block / rubber on the damper | a rubber block / a strap |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

This car has no `Spring Stiffness` setting. Its springs are fixed: front 21.8 kN/m at the wheel, 1.37 Hz; rear 19.3 kN/m at the wheel, 1.78 Hz.
Only the ring moves the height: by the "ride height gained" figure above.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 38 mm below | 0 / 129 mm | 26 mm below | 34 / 108 mm |
| Gravel · Balanced | 12 mm below | 25 / 103 mm | at it | 59 / 85 mm |

- Tarmac · Balanced: the front rests on its bump stop (the rubber carries 3 % of that corner's weight).
- This follows from the car's weight alone. **It is not checked in the running game**: say so when you use it.

### The bump stops

- Front: on its bump stop the corner goes from 18 kN/m to about 85 kN/m within 5 mm, and about 95 kN/m at 10 mm. From the design height a wheel reaches it with about 700 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 17 kN/m to about 210 kN/m within 5 mm, and about 225 kN/m at 10 mm. From the design height a wheel reaches it with about 1100 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.7° more negative | 0.03° toe-out | no change | no change |
| 20 mm higher | 0.2° more negative | 0.07° toe-out | no change | no change |
| 10 mm higher | 0.1° more negative | 0.05° toe-out | no change | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | no change | 0.07° toe-in | no change | no change |
| 20 mm lower | no change | 0.16° toe-in | no change | no change |

- `Toe Front`: `0.0001` = 0.04° per wheel. The whole range, ±`0.001`, is ±0.42°. Positive = toe-in.
- The car has no `Camber Front` setting: the front wheels have -2.2° at the design height.
- The car has no `Camber Rear` setting: the rear wheels have 0.0° at the design height.
- The rear is a live axle: both wheels sit on one beam, so camber and toe do not change when the car is raised or lowered, and they have no setting.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: no setting. The car's own bar adds 9.9 kN/m to the spring's 21.8.
- Rear: no setting. The car's own bar adds 13.1 kN/m to the spring's 19.3.

### Weight

In a stage the car weighs about 1017 kg in all: 772 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
