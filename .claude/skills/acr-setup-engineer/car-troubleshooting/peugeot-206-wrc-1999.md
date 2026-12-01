---
car: "Peugeot 206 WRC 1999"
game: "ACR"
save_ids: ["Peugeot206"]
---

# Peugeot 206 WRC 1999 — suspension numbers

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
| **F**, the force each spring carries at rest | 3560 N | 2600 N |
| Ride height gained per `0.001` of ring | 1.1 mm | 1.1 mm |
| Room before the bump stop, at the design height | 43 mm | 54 mm |
| Room before the droop stop, at the design height | 135 mm | 126 mm |
| Wheel travel between the two stops (fixed) | 178 mm | 180 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs (every other surface)**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `40000` | `0.089` | 33.9 kN/m | 1.60 Hz |
| `45000` | `0.079` | 38.1 kN/m | 1.70 Hz |
| `50000` | `0.071` | 42.4 kN/m | 1.79 Hz |
| `55000` | `0.065` | 46.6 kN/m | 1.88 Hz |
| `60000` | `0.059` | 50.9 kN/m | 1.96 Hz |
| `65000` | `0.055` | 55.1 kN/m | 2.04 Hz |
| `70000` | `0.051` | 59.3 kN/m | 2.12 Hz |

**Front springs on Gravel**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `35000` | `0.102` | 29.7 kN/m | 1.50 Hz |
| `40000` | `0.089` | 33.9 kN/m | 1.60 Hz |
| `45000` | `0.079` | 38.1 kN/m | 1.70 Hz |
| `50000` | `0.071` | 42.4 kN/m | 1.79 Hz |
| `55000` | `0.065` | 46.6 kN/m | 1.88 Hz |

**Rear springs (every other surface)**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `30000` | `0.087` | 24.9 kN/m | 1.62 Hz |
| `35000` | `0.074` | 29.0 kN/m | 1.75 Hz |
| `40000` | `0.065` | 33.2 kN/m | 1.87 Hz |
| `45000` | `0.058` | 37.3 kN/m | 1.98 Hz |
| `50000` | `0.052` | 41.5 kN/m | 2.09 Hz |
| `55000` | `0.047` | 45.6 kN/m | 2.19 Hz |
| `60000` | `0.043` | 49.8 kN/m | 2.29 Hz |

**Rear springs on Gravel**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `30000` | `0.087` | 24.9 kN/m | 1.62 Hz |
| `35000` | `0.074` | 29.0 kN/m | 1.75 Hz |
| `40000` | `0.065` | 33.2 kN/m | 1.87 Hz |
| `45000` | `0.058` | 37.3 kN/m | 1.98 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 2 mm above | 45 / 129 mm | 3 mm above | 59 / 118 mm |
| Gravel · Balanced | 53 mm above | 99 / 81 mm | 56 mm above | 114 / 69 mm |

### The bump stops

- Front: on its bump stop the corner goes from 58 kN/m to about 150 kN/m within 5 mm, and about 195 kN/m at 10 mm. From the design height a wheel reaches it with about 2400 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 45 kN/m to about 140 kN/m within 5 mm, and about 185 kN/m at 10 mm. From the design height a wheel reaches it with about 2300 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 1.1° less negative | 0.05° toe-out | 0.9° less negative | no change |
| 20 mm higher | 0.5° less negative | no change | 0.4° less negative | no change |
| 10 mm higher | 0.3° less negative | no change | 0.2° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.3° more negative | no change | 0.2° more negative | no change |
| 20 mm lower | 0.5° more negative | no change | 0.4° more negative | no change |

- `Toe Front`: `0.0001` = 0.06° per wheel. The whole range, ±`0.01`, is ±6.13°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.07° per wheel. The whole range, ±`0.01`, is ±7.34°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `19500` (Tarmac default) adds 39.0 kN/m to the spring's 50.7. `28500` (the maximum) adds 57.0.
- Rear: `16500` (Tarmac default) adds 33.0 kN/m to the spring's 37.1. `23500` (the maximum) adds 47.0.

### Weight

In a stage the car weighs about 1354 kg in all: 1108 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
