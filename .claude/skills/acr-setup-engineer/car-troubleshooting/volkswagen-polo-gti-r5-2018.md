---
car: "Volkswagen Polo GTI R5 2018"
game: "ACR"
save_ids: ["VWPoloGTIR5"]
---

# Volkswagen Polo GTI R5 2018 — suspension numbers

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
| **F**, the force each spring carries at rest | 3360 N | 2420 N |
| Ride height gained per `0.001` of ring | 1.1 mm | 1.0 mm |
| Room before the bump stop, at the design height | 61 mm | 70 mm |
| Room before the droop stop, at the design height | 137 mm | 98 mm |
| Wheel travel between the two stops (fixed) | 198 mm | 168 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs (every other surface)**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `40000` | `0.084` | 35.3 kN/m | 1.67 Hz |
| `45000` | `0.075` | 39.7 kN/m | 1.77 Hz |
| `50000` | `0.067` | 44.1 kN/m | 1.86 Hz |
| `55000` | `0.061` | 48.5 kN/m | 1.95 Hz |
| `60000` | `0.056` | 53.0 kN/m | 2.04 Hz |
| `65000` | `0.052` | 57.4 kN/m | 2.12 Hz |

**Front springs on Gravel**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `40000` | `0.084` | 35.3 kN/m | 1.67 Hz |
| `45000` | `0.075` | 39.7 kN/m | 1.77 Hz |
| `50000` | `0.067` | 44.1 kN/m | 1.86 Hz |
| `55000` | `0.061` | 48.5 kN/m | 1.95 Hz |
| `60000` | `0.056` | 53.0 kN/m | 2.04 Hz |

**Rear springs (every other surface)**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `37500` | `0.065` | 34.3 kN/m | 1.92 Hz |
| `42500` | `0.057` | 38.9 kN/m | 2.04 Hz |
| `47500` | `0.051` | 43.5 kN/m | 2.16 Hz |
| `52500` | `0.046` | 48.1 kN/m | 2.27 Hz |
| `57500` | `0.042` | 52.6 kN/m | 2.38 Hz |
| `62500` | `0.039` | 57.2 kN/m | 2.48 Hz |

**Rear springs on Gravel**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `37500` | `0.065` | 34.3 kN/m | 1.92 Hz |
| `42500` | `0.057` | 38.9 kN/m | 2.04 Hz |
| `47500` | `0.051` | 43.5 kN/m | 2.16 Hz |
| `52500` | `0.046` | 48.1 kN/m | 2.27 Hz |
| `57500` | `0.042` | 52.6 kN/m | 2.38 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 2 mm above | 66 / 126 mm | 3 mm above | 76 / 91 mm |
| Gravel · Balanced | 64 mm above | 134 / 71 mm | 67 mm above | 145 / 31 mm |

### The bump stops

- Front: on its bump stop the corner goes from 69 kN/m to about 185 kN/m within 5 mm, and about 245 kN/m at 10 mm. From the design height a wheel reaches it with about 3700 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 65 kN/m to about 140 kN/m within 5 mm, and about 160 kN/m at 10 mm. From the design height a wheel reaches it with about 4000 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.7° less negative | no change | 0.7° less negative | 0.05° toe-in |
| 20 mm higher | 0.3° less negative | no change | 0.3° less negative | no change |
| 10 mm higher | 0.2° less negative | no change | 0.2° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.1° more negative | no change | 0.1° more negative | no change |
| 20 mm lower | 0.2° more negative | 0.05° toe-out | 0.3° more negative | no change |

- `Toe Front`: `0.0001` = 0.04° per wheel. The whole range, ±`0.01`, is ±4.37°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.03° per wheel. The whole range, ±`0.01`, is ±3.00°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `19500` (Tarmac default) adds 39.0 kN/m to the spring's 48.3. `17500` (the maximum) adds 35.0.
- Rear: `16500` (Tarmac default) adds 33.0 kN/m to the spring's 47.8. `22500` (the maximum) adds 45.0.

### Weight

In a stage the car weighs about 1326 kg in all: 1081 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
