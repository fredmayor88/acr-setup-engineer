---
car: "Audi Quattro Gr.4 1981"
game: "ACR"
save_ids: ["AudiQuattroGr4"]
---

# Audi Quattro Gr.4 1981 — suspension numbers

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
| **F**, the force each spring carries at rest | 3460 N | 2270 N |
| Ride height gained per `0.001` of ring | 1.0 mm | 1.1 mm |
| Room before the bump stop, at the design height | 66 mm | 68 mm |
| Room before the droop stop, at the design height | 132 mm | 110 mm |
| Wheel travel between the two stops (fixed) | 198 mm | 177 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `40000` | `0.087` | 36.4 kN/m | 1.65 Hz |
| `50000` | `0.069` | 45.4 kN/m | 1.85 Hz |
| `60000` | `0.058` | 54.5 kN/m | 2.03 Hz |
| `70000` | `0.049` | 63.6 kN/m | 2.19 Hz |
| `80000` | `0.043` | 72.7 kN/m | 2.34 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `35000` | `0.065` | 30.9 kN/m | 1.89 Hz |
| `40000` | `0.057` | 35.3 kN/m | 2.03 Hz |
| `45000` | `0.051` | 39.7 kN/m | 2.15 Hz |
| `50000` | `0.045` | 44.1 kN/m | 2.26 Hz |
| `55000` | `0.041` | 48.5 kN/m | 2.38 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 2 mm above | 70 / 124 mm | 4 mm above | 73 / 103 mm |
| Gravel · Balanced | 2 mm above | 70 / 124 mm | 3 mm above | 73 / 103 mm |

### The bump stops

- Front: on its bump stop the corner goes from 60 kN/m to about 155 kN/m within 5 mm, and about 165 kN/m at 10 mm. From the design height a wheel reaches it with about 3550 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 52 kN/m to about 100 kN/m within 5 mm, and about 110 kN/m at 10 mm. From the design height a wheel reaches it with about 3300 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.6° less negative | 0.13° toe-out | 0.7° less negative | no change |
| 20 mm higher | 0.3° less negative | 0.05° toe-out | 0.4° less negative | no change |
| 10 mm higher | 0.1° less negative | no change | 0.2° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.1° more negative | no change | 0.2° more negative | no change |
| 20 mm lower | 0.2° more negative | no change | 0.3° more negative | no change |

- `Toe Front`: `0.0001` = 0.05° per wheel. The whole range, ±`0.01`, is ±4.69°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.03° per wheel. The whole range, ±`0.01`, is ±3.26°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: no setting. The car's own bar adds 0.0 kN/m to the spring's 45.3.
- Rear: `8500` (Tarmac default) adds 17.0 kN/m to the spring's 43.9. `14000` (the maximum) adds 28.0.

### Weight

In a stage the car weighs about 1311 kg in all: 1065 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
