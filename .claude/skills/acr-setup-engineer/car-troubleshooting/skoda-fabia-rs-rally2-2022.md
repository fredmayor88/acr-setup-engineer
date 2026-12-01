---
car: "Skoda Fabia RS Rally2 2022"
game: "ACR"
save_ids: ["SkodaFabiaRSRally2"]
---

# Skoda Fabia RS Rally2 2022 — suspension numbers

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
| **F**, the force each spring carries at rest | 3310 N | 2550 N |
| Ride height gained per `0.001` of ring | 1.0 mm | 1.1 mm |
| Room before the bump stop, at the design height | 36 mm | 47 mm |
| Room before the droop stop, at the design height | 174 mm | 157 mm |
| Wheel travel between the two stops (fixed) | 210 mm | 204 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs (every other surface)**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `30000` | `0.110` | 27.4 kN/m | 1.47 Hz |
| `35000` | `0.095` | 31.9 kN/m | 1.58 Hz |
| `40000` | `0.083` | 36.5 kN/m | 1.69 Hz |
| `45000` | `0.074` | 41.1 kN/m | 1.80 Hz |
| `50000` | `0.066` | 45.6 kN/m | 1.89 Hz |
| `55000` | `0.060` | 50.2 kN/m | 1.99 Hz |
| `60000` | `0.055` | 54.7 kN/m | 2.07 Hz |

**Front springs on Gravel**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `15000` | `0.221` | 13.7 kN/m | 1.04 Hz |
| `17500` | `0.189` | 16.0 kN/m | 1.12 Hz |
| `20000` | `0.165` | 18.2 kN/m | 1.20 Hz |
| `22500` | `0.147` | 20.5 kN/m | 1.27 Hz |
| `25000` | `0.132` | 22.8 kN/m | 1.34 Hz |
| `27500` | `0.120` | 25.1 kN/m | 1.40 Hz |
| `30000` | `0.110` | 27.4 kN/m | 1.47 Hz |
| `32500` | `0.102` | 29.7 kN/m | 1.53 Hz |
| `35000` | `0.095` | 31.9 kN/m | 1.58 Hz |
| `37500` | `0.088` | 34.2 kN/m | 1.64 Hz |

**Rear springs (every other surface)**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `30000` | `0.085` | 27.0 kN/m | 1.67 Hz |
| `35000` | `0.073` | 31.5 kN/m | 1.80 Hz |
| `40000` | `0.064` | 36.0 kN/m | 1.92 Hz |
| `45000` | `0.057` | 40.5 kN/m | 2.04 Hz |
| `50000` | `0.051` | 45.0 kN/m | 2.15 Hz |
| `55000` | `0.046` | 49.5 kN/m | 2.26 Hz |
| `60000` | `0.042` | 54.0 kN/m | 2.36 Hz |

**Rear springs on Gravel**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `15000` | `0.170` | 13.5 kN/m | 1.18 Hz |
| `17500` | `0.145` | 15.7 kN/m | 1.27 Hz |
| `20000` | `0.127` | 18.0 kN/m | 1.36 Hz |
| `22500` | `0.113` | 20.2 kN/m | 1.44 Hz |
| `25000` | `0.102` | 22.5 kN/m | 1.52 Hz |
| `27500` | `0.093` | 24.7 kN/m | 1.60 Hz |
| `30000` | `0.085` | 27.0 kN/m | 1.67 Hz |
| `32500` | `0.078` | 29.2 kN/m | 1.73 Hz |
| `35000` | `0.073` | 31.5 kN/m | 1.80 Hz |
| `37500` | `0.068` | 33.7 kN/m | 1.86 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 3 mm above | 40 / 161 mm | 5 mm above | 53 / 145 mm |
| Gravel · Balanced | 92 mm above | 135 / 80 mm | 97 mm above | 150 / 60 mm |

### The bump stops

- Front: on its bump stop the corner goes from 59 kN/m to about 190 kN/m within 5 mm, and about 240 kN/m at 10 mm. From the design height a wheel reaches it with about 2000 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 53 kN/m to about 145 kN/m within 5 mm, and about 180 kN/m at 10 mm. From the design height a wheel reaches it with about 2300 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.6° less negative | 0.03° toe-in | 0.8° less negative | no change |
| 20 mm higher | 0.3° less negative | no change | 0.4° less negative | no change |
| 10 mm higher | 0.1° less negative | no change | 0.2° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.1° more negative | no change | 0.2° more negative | no change |
| 20 mm lower | 0.2° more negative | no change | 0.3° more negative | no change |

- `Toe Front`: `0.0001` = 0.05° per wheel. The whole range, ±`0.01`, is ±4.54°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.04° per wheel. The whole range, ±`0.01`, is ±4.46°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `11750` (Tarmac default) adds 23.5 kN/m to the spring's 49.9. `17450` (the maximum) adds 34.9.
- Rear: `16750` (Tarmac default) adds 33.5 kN/m to the spring's 44.6. `29750` (the maximum) adds 59.5.

### Weight

In a stage the car weighs about 1328 kg in all: 1097 kg of car, the fuel (its starting amount is not in the car's data) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
