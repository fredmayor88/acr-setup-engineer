---
car: "Peugeot 208 Rally4 2020"
game: "ACR"
save_ids: ["Peugeot208Rally4"]
---

# Peugeot 208 Rally4 2020 — suspension numbers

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
| **F**, the force each spring carries at rest | 3030 N | 2570 N |
| Ride height gained per `0.001` of ring | 1.0 mm | 1.1 mm |
| Room before the bump stop, at the design height | 109 mm | 129 mm |
| Room before the droop stop, at the design height | 103 mm | 91 mm |
| Wheel travel between the two stops (fixed) | 213 mm | 220 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `31000` | `0.098` | 28.2 kN/m | 1.56 Hz |
| `36100` | `0.084` | 32.9 kN/m | 1.68 Hz |
| `41200` | `0.074` | 37.5 kN/m | 1.80 Hz |
| `46300` | `0.065` | 42.1 kN/m | 1.90 Hz |
| `51400` | `0.059` | 46.8 kN/m | 2.01 Hz |
| `56500` | `0.054` | 51.4 kN/m | 2.10 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `28000` | `0.092` | 24.4 kN/m | 1.59 Hz |
| `32800` | `0.078` | 28.6 kN/m | 1.72 Hz |
| `37600` | `0.068` | 32.8 kN/m | 1.84 Hz |
| `42400` | `0.061` | 36.9 kN/m | 1.96 Hz |
| `47200` | `0.054` | 41.1 kN/m | 2.07 Hz |
| `52000` | `0.049` | 45.3 kN/m | 2.17 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | at it | 116 / 99 mm | 2 mm above | 130 / 89 mm |
| Tarmac · Aggressive | at it | 116 / 99 mm | 2 mm above | 130 / 89 mm |
| Gravel · Balanced | 60 mm above | 182 / 43 mm | 57 mm above | 185 / 34 mm |

### The bump stops

- Front: on its bump stop the corner goes from 65 kN/m to about 225 kN/m within 5 mm, and about 295 kN/m at 10 mm. From the design height a wheel reaches it with about 5850 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 21 kN/m to about 95 kN/m within 5 mm, and about 120 kN/m at 10 mm. From the design height a wheel reaches it with about 4100 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.6° less negative | 0.43° toe-in | 1.5° less negative | 0.09° toe-in |
| 20 mm higher | 0.3° less negative | 0.24° toe-in | 0.8° less negative | 0.06° toe-in |
| 10 mm higher | 0.1° less negative | 0.13° toe-in | 0.4° less negative | 0.03° toe-in |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.1° more negative | 0.15° toe-out | 0.4° more negative | 0.04° toe-out |
| 20 mm lower | 0.2° more negative | 0.31° toe-out | 0.8° more negative | 0.09° toe-out |

- `Toe Front`: `0.0001` = 0.05° per wheel. The whole range, ±`0.001`, is ±0.51°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `8932` (Tarmac default) adds 17.9 kN/m to the spring's 42.1. `17125` (the maximum) adds 34.3.
- Rear: `15200` (Tarmac default) adds 30.4 kN/m to the spring's 36.9. `21500` (the maximum) adds 43.0.

### Weight

In a stage the car weighs about 1230 kg in all: 985 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
