---
car: "Subaru Impreza 555 (S3) 1993"
game: "ACR"
save_ids: ["SubaruImprezaS3"]
---

# Subaru Impreza 555 (S3) 1993 — suspension numbers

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
| **F**, the force each spring carries at rest | 3620 N | 2370 N |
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
| `50000` | `0.072` | 44.1 kN/m | 1.80 Hz |
| `55000` | `0.066` | 48.5 kN/m | 1.88 Hz |
| `60000` | `0.060` | 53.0 kN/m | 1.97 Hz |
| `65000` | `0.056` | 57.4 kN/m | 2.05 Hz |
| `70000` | `0.052` | 61.8 kN/m | 2.13 Hz |
| `75000` | `0.048` | 66.2 kN/m | 2.20 Hz |
| `80000` | `0.045` | 70.6 kN/m | 2.27 Hz |
| `85000` | `0.043` | 75.0 kN/m | 2.34 Hz |
| `90000` | `0.040` | 79.4 kN/m | 2.41 Hz |

**Front springs on Gravel**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `28000` | `0.129` | 24.7 kN/m | 1.34 Hz |
| `33000` | `0.110` | 29.1 kN/m | 1.46 Hz |
| `38000` | `0.095` | 33.5 kN/m | 1.57 Hz |
| `43000` | `0.084` | 38.0 kN/m | 1.67 Hz |
| `48000` | `0.075` | 42.4 kN/m | 1.76 Hz |

**Rear springs (every other surface)**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `35000` | `0.068` | 32.0 kN/m | 1.87 Hz |
| `40000` | `0.059` | 36.6 kN/m | 2.00 Hz |
| `45000` | `0.053` | 41.2 kN/m | 2.13 Hz |
| `50000` | `0.047` | 45.8 kN/m | 2.24 Hz |
| `55000` | `0.043` | 50.3 kN/m | 2.35 Hz |
| `60000` | `0.039` | 54.9 kN/m | 2.45 Hz |
| `65000` | `0.036` | 59.5 kN/m | 2.55 Hz |

**Rear springs on Gravel**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `23000` | `0.103` | 21.1 kN/m | 1.52 Hz |
| `26000` | `0.091` | 23.8 kN/m | 1.62 Hz |
| `29000` | `0.082` | 26.5 kN/m | 1.71 Hz |
| `32000` | `0.074` | 29.3 kN/m | 1.79 Hz |
| `35000` | `0.068` | 32.0 kN/m | 1.87 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 2 mm above | 66 / 126 mm | 4 mm above | 77 / 91 mm |
| Gravel · Balanced | 48 mm above | 116 / 86 mm | 53 mm above | 131 / 44 mm |

### The bump stops

- Front: on its bump stop the corner goes from 75 kN/m to about 190 kN/m within 5 mm, and about 250 kN/m at 10 mm. From the design height a wheel reaches it with about 4000 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 62 kN/m to about 140 kN/m within 5 mm, and about 155 kN/m at 10 mm. From the design height a wheel reaches it with about 3850 N more load than at rest (the car's own springs).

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
- Front: `12500` (Tarmac default) adds 25.0 kN/m to the spring's 52.7. `24500` (the maximum) adds 49.0.
- Rear: `13500` (Tarmac default) adds 27.0 kN/m to the spring's 45.5. `21500` (the maximum) adds 43.0.

### Weight

In a stage the car weighs about 1343 kg in all: 1098 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
