---
car: "Fiat 131 Abarth 1976"
game: "ACR"
save_ids: ["Fiat131Abarth"]
---

# Fiat 131 Abarth 1976 — suspension numbers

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
| **F**, the force each spring carries at rest | 2800 N | 2470 N |
| Ride height gained per `0.001` of ring | 1.1 mm | 1.1 mm |
| Room before the bump stop, at the design height | 74 mm | 88 mm |
| Room before the droop stop, at the design height | 64 mm | 76 mm |
| Wheel travel between the two stops (fixed) | 138 mm | 164 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `20200` | `0.139` | 16.2 kN/m | 1.27 Hz |
| `24200` | `0.116` | 19.5 kN/m | 1.39 Hz |
| `28200` | `0.099` | 22.7 kN/m | 1.50 Hz |
| `32200` | `0.087` | 25.9 kN/m | 1.60 Hz |
| `36200` | `0.077` | 29.1 kN/m | 1.70 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `20678` | `0.119` | 15.9 kN/m | 1.35 Hz |
| `23678` | `0.104` | 18.2 kN/m | 1.45 Hz |
| `26678` | `0.093` | 20.5 kN/m | 1.53 Hz |
| `29678` | `0.083` | 22.8 kN/m | 1.62 Hz |
| `32678` | `0.076` | 25.2 kN/m | 1.70 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 58 mm below | 16 / 112 mm | 50 mm below | 39 / 120 mm |
| Gravel · Balanced | at it | 78 / 62 mm | 8 mm above | 100 / 66 mm |
| Snow · Balanced | at it | 78 / 62 mm | 8 mm above | 100 / 66 mm |

### The bump stops

- Front: on its bump stop the corner goes from 36 kN/m to about 130 kN/m within 5 mm, and about 140 kN/m at 10 mm. From the design height a wheel reaches it with about 2300 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 31 kN/m to about 75 kN/m within 5 mm, and about 85 kN/m at 10 mm. From the design height a wheel reaches it with about 2400 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 1.3° less negative | 0.19° toe-in | 1.3° less negative | 0.15° toe-out |
| 20 mm higher | 0.6° less negative | 0.07° toe-in | 0.6° less negative | 0.06° toe-out |
| 10 mm higher | 0.3° less negative | no change | 0.3° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.3° more negative | no change | 0.3° more negative | no change |
| 20 mm lower | 0.5° more negative | no change | 0.6° more negative | 0.04° toe-in |

- `Toe Front`: `0.0001` = 0.06° per wheel. The whole range, ±`0.001`, is ±0.57°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.03° per wheel. The whole range, ±`0.001`, is ±0.31°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `7500` (Tarmac default) adds 15.0 kN/m to the spring's 34.5. `11500` (the maximum) adds 23.0.
- Rear: `0` (Tarmac default) adds 0.0 kN/m to the spring's 22.1. `4500` (the maximum) adds 9.0.

### Weight

In a stage the car weighs about 1140 kg in all: 875 kg of car, 34 kg of fuel (46 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
