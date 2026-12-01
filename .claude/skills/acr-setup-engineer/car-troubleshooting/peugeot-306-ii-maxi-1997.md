---
car: "Peugeot 306 II Maxi 1997"
game: "ACR"
save_ids: ["Peugeot306IIMaxiKitCar"]
---

# Peugeot 306 II Maxi 1997 — suspension numbers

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
| **F**, the force each spring carries at rest | 2860 N | 1670 N |
| Ride height gained per `0.001` of ring | 1.0 mm | 1.1 mm |
| Room before the bump stop, at the design height | 109 mm | 129 mm |
| Room before the droop stop, at the design height | 103 mm | 91 mm |
| Wheel travel between the two stops (fixed) | 213 mm | 220 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs (every other surface)**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `40000` | `0.071` | 36.4 kN/m | 1.82 Hz |
| `50000` | `0.057` | 45.5 kN/m | 2.04 Hz |
| `60000` | `0.048` | 54.6 kN/m | 2.23 Hz |
| `70000` | `0.041` | 63.7 kN/m | 2.41 Hz |
| `80000` | `0.036` | 72.8 kN/m | 2.58 Hz |
| `90000` | `0.032` | 81.9 kN/m | 2.73 Hz |
| `100000` | `0.029` | 91.0 kN/m | 2.88 Hz |
| `110000` | `0.026` | 100.1 kN/m | 3.02 Hz |
| `120000` | `0.024` | 109.2 kN/m | 3.16 Hz |

**Front springs on Gravel**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `25000` | `0.114` | 22.8 kN/m | 1.44 Hz |
| `30000` | `0.095` | 27.3 kN/m | 1.58 Hz |
| `35000` | `0.082` | 31.9 kN/m | 1.70 Hz |
| `40000` | `0.071` | 36.4 kN/m | 1.82 Hz |
| `45000` | `0.063` | 41.0 kN/m | 1.93 Hz |
| `50000` | `0.057` | 45.5 kN/m | 2.04 Hz |
| `55000` | `0.052` | 50.1 kN/m | 2.14 Hz |
| `60000` | `0.048` | 54.6 kN/m | 2.23 Hz |

**Rear springs (every other surface)**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `40000` | `0.042` | 34.8 kN/m | 2.36 Hz |
| `50000` | `0.033` | 43.6 kN/m | 2.63 Hz |
| `60000` | `0.028` | 52.3 kN/m | 2.89 Hz |
| `70000` | `0.024` | 61.0 kN/m | 3.12 Hz |
| `80000` | `0.021` | 69.7 kN/m | 3.33 Hz |
| `90000` | `0.019` | 78.4 kN/m | 3.53 Hz |
| `100000` | `0.017` | 87.1 kN/m | 3.73 Hz |
| `110000` | `0.015` | 95.8 kN/m | 3.91 Hz |
| `120000` | `0.014` | 104.5 kN/m | 4.08 Hz |

**Rear springs on Gravel**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `25000` | `0.067` | 21.8 kN/m | 1.86 Hz |
| `30000` | `0.056` | 26.1 kN/m | 2.04 Hz |
| `35000` | `0.048` | 30.5 kN/m | 2.20 Hz |
| `40000` | `0.042` | 34.8 kN/m | 2.36 Hz |
| `45000` | `0.037` | 39.2 kN/m | 2.50 Hz |
| `50000` | `0.033` | 43.6 kN/m | 2.63 Hz |
| `55000` | `0.030` | 47.9 kN/m | 2.76 Hz |
| `60000` | `0.028` | 52.3 kN/m | 2.89 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 2 mm above | 117 / 98 mm | 3 mm above | 132 / 88 mm |
| Gravel · Balanced | 45 mm above | 165 / 58 mm | 51 mm above | 179 / 40 mm |

### The bump stops

- Front: on its bump stop the corner goes from 96 kN/m to about 255 kN/m within 5 mm, and about 330 kN/m at 10 mm. From the design height a wheel reaches it with about 8650 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 21 kN/m to about 95 kN/m within 5 mm, and about 120 kN/m at 10 mm. From the design height a wheel reaches it with about 3900 N more load than at rest (the car's own springs).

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
- Front: `7500` (Tarmac default) adds 15.0 kN/m to the spring's 63.5. `16500` (the maximum) adds 33.0.
- Rear: `8500` (Tarmac default) adds 17.0 kN/m to the spring's 34.9. `22500` (the maximum) adds 45.0.

### Weight

In a stage the car weighs about 1079 kg in all: 834 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
