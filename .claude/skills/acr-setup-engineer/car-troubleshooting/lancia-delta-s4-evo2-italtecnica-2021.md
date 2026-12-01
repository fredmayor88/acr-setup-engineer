---
car: "Lancia Delta S4 Evo2 Italtecnica 2021"
game: "ACR"
save_ids: ["LanciaDeltaS4Evo2"]
---

# Lancia Delta S4 Evo2 Italtecnica 2021 — suspension numbers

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
| **F**, the force each spring carries at rest | 3080 N | 2960 N |
| Ride height gained per `0.001` of ring | 1.6 mm | 1.1 mm |
| Room before the bump stop, at the design height | 94 mm | 102 mm |
| Room before the droop stop, at the design height | 94 mm | 114 mm |
| Wheel travel between the two stops (fixed) | 187 mm | 216 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `35000` | `0.088` | 14.3 kN/m | 1.34 Hz |
| `40000` | `0.077` | 16.4 kN/m | 1.44 Hz |
| `45000` | `0.068` | 18.4 kN/m | 1.52 Hz |
| `50000` | `0.062` | 20.5 kN/m | 1.61 Hz |
| `55000` | `0.056` | 22.5 kN/m | 1.69 Hz |
| `60000` | `0.051` | 24.6 kN/m | 1.76 Hz |
| `65000` | `0.047` | 26.6 kN/m | 1.83 Hz |
| `70000` | `0.044` | 28.7 kN/m | 1.90 Hz |
| `75000` | `0.041` | 30.7 kN/m | 1.97 Hz |
| `80000` | `0.038` | 32.8 kN/m | 2.03 Hz |
| `85000` | `0.036` | 34.8 kN/m | 2.10 Hz |
| `90000` | `0.034` | 36.9 kN/m | 2.16 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `25000` | `0.118` | 19.5 kN/m | 1.36 Hz |
| `30000` | `0.099` | 23.4 kN/m | 1.49 Hz |
| `35000` | `0.085` | 27.3 kN/m | 1.61 Hz |
| `40000` | `0.074` | 31.2 kN/m | 1.72 Hz |
| `45000` | `0.066` | 35.1 kN/m | 1.83 Hz |
| `50000` | `0.059` | 39.0 kN/m | 1.92 Hz |
| `55000` | `0.054` | 42.8 kN/m | 2.02 Hz |
| `60000` | `0.049` | 46.7 kN/m | 2.11 Hz |
| `65000` | `0.046` | 50.6 kN/m | 2.19 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 6 mm above | 100 / 88 mm | 3 mm below | 99 / 116 mm |
| Gravel · Balanced | 66 mm above | 160 / 27 mm | 46 mm above | 149 / 68 mm |

### The bump stops

- Front: on its bump stop the corner goes from 31 kN/m to about 170 kN/m within 5 mm, and about 215 kN/m at 10 mm. From the design height a wheel reaches it with about 2900 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 38 kN/m to about 195 kN/m within 5 mm, and about 215 kN/m at 10 mm. From the design height a wheel reaches it with about 3950 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 1.1° less negative | 0.20° toe-out | 1.1° less negative | no change |
| 20 mm higher | 0.6° less negative | 0.07° toe-out | 0.6° less negative | no change |
| 10 mm higher | 0.3° less negative | no change | 0.3° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.4° more negative | no change | 0.3° more negative | no change |
| 20 mm lower | 0.7° more negative | no change | 0.7° more negative | no change |

- `Toe Front`: `0.0001` = 0.05° per wheel. The whole range, ±`0.01`, is ±5.39°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.03° per wheel. The whole range, ±`0.01`, is ±3.24°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `4500` (Tarmac default) adds 9.0 kN/m to the spring's 30.8. `9000` (the maximum) adds 18.0.
- Rear: `2500` (Tarmac default) adds 5.0 kN/m to the spring's 38.9. `11000` (the maximum) adds 22.0.

### Weight

In a stage the car weighs about 1135 kg in all: 870 kg of car, 34 kg of fuel (46 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
