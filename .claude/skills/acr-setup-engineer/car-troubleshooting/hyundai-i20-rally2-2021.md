---
car: "Hyundai i20 Rally2 2021"
game: "ACR"
save_ids: ["HyundaiI20NRally2"]
---

# Hyundai i20 Rally2 2021 — suspension numbers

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
| **F**, the force each spring carries at rest | 3480 N | 2750 N |
| Ride height gained per `0.001` of ring | 1.1 mm | 1.1 mm |
| Room before the bump stop, at the design height | 35 mm | 47 mm |
| Room before the droop stop, at the design height | 148 mm | 130 mm |
| Wheel travel between the two stops (fixed) | 183 mm | 177 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs (every other surface)**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `38000` | `0.091` | 30.7 kN/m | 1.56 Hz |
| `44000` | `0.079` | 35.6 kN/m | 1.68 Hz |
| `50000` | `0.070` | 40.4 kN/m | 1.79 Hz |
| `56000` | `0.062` | 45.3 kN/m | 1.90 Hz |

**Front springs on Gravel**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `21000` | `0.166` | 17.0 kN/m | 1.16 Hz |
| `23000` | `0.151` | 18.6 kN/m | 1.22 Hz |
| `25000` | `0.139` | 20.2 kN/m | 1.27 Hz |
| `27000` | `0.129` | 21.8 kN/m | 1.32 Hz |

**Rear springs (every other surface)**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `38000` | `0.072` | 30.9 kN/m | 1.76 Hz |
| `44000` | `0.062` | 35.8 kN/m | 1.89 Hz |
| `50000` | `0.055` | 40.6 kN/m | 2.02 Hz |
| `56000` | `0.049` | 45.5 kN/m | 2.14 Hz |

**Rear springs on Gravel**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `21000` | `0.131` | 17.1 kN/m | 1.31 Hz |
| `23000` | `0.119` | 18.7 kN/m | 1.37 Hz |
| `25000` | `0.110` | 20.3 kN/m | 1.43 Hz |
| `27000` | `0.102` | 21.9 kN/m | 1.48 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 3 mm above | 38 / 138 mm | 3 mm above | 51 / 121 mm |
| Gravel · Balanced | 46 mm above | 84 / 98 mm | 50 mm above | 100 / 78 mm |

### The bump stops

- Front: on its bump stop the corner goes from 48 kN/m to about 160 kN/m within 5 mm, and about 205 kN/m at 10 mm. From the design height a wheel reaches it with about 1600 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 48 kN/m to about 130 kN/m within 5 mm, and about 160 kN/m at 10 mm. From the design height a wheel reaches it with about 2150 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 1.1° less negative | 0.04° toe-out | 1.3° less negative | no change |
| 20 mm higher | 0.5° less negative | no change | 0.6° less negative | no change |
| 10 mm higher | 0.3° less negative | no change | 0.3° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.2° more negative | no change | 0.3° more negative | no change |
| 20 mm lower | 0.5° more negative | no change | 0.6° more negative | no change |

- `Toe Front`: `0.0001` = 0.04° per wheel. The whole range, ±`0.01`, is ±4.36°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.04° per wheel. The whole range, ±`0.01`, is ±4.40°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `5500` (Tarmac default) adds 11.0 kN/m to the spring's 40.3. `6000` (the maximum) adds 12.0.
- Rear: `11500` (Tarmac default) adds 23.0 kN/m to the spring's 40.4. `25000` (the maximum) adds 50.0.

### Weight

In a stage the car weighs about 1331 kg in all: 1100 kg of car, the fuel (its starting amount is not in the car's data) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
