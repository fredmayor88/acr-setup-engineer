---
car: "Citroen Xsara WRC 2003"
game: "ACR"
save_ids: ["CitroenXsaraWRC"]
---

# Citroen Xsara WRC 2003 — suspension numbers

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
| **F**, the force each spring carries at rest | 3570 N | 2730 N |
| Ride height gained per `0.001` of ring | 1.1 mm | 1.1 mm |
| Room before the bump stop, at the design height | 43 mm | 54 mm |
| Room before the droop stop, at the design height | 135 mm | 126 mm |
| Wheel travel between the two stops (fixed) | 178 mm | 180 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `27500` | `0.130` | 23.3 kN/m | 1.33 Hz |
| `32500` | `0.110` | 27.5 kN/m | 1.44 Hz |
| `37500` | `0.095` | 31.8 kN/m | 1.55 Hz |
| `42500` | `0.084` | 36.0 kN/m | 1.65 Hz |
| `47500` | `0.075` | 40.3 kN/m | 1.74 Hz |
| `52500` | `0.068` | 44.5 kN/m | 1.83 Hz |
| `57500` | `0.062` | 48.7 kN/m | 1.92 Hz |
| `62500` | `0.057` | 53.0 kN/m | 2.00 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `30000` | `0.091` | 24.9 kN/m | 1.58 Hz |
| `35000` | `0.078` | 29.0 kN/m | 1.70 Hz |
| `40000` | `0.068` | 33.2 kN/m | 1.82 Hz |
| `45000` | `0.061` | 37.3 kN/m | 1.93 Hz |
| `50000` | `0.055` | 41.5 kN/m | 2.04 Hz |
| `55000` | `0.050` | 45.6 kN/m | 2.14 Hz |
| `60000` | `0.045` | 49.8 kN/m | 2.23 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | at it | 44 / 130 mm | 3 mm above | 58 / 118 mm |
| Gravel · Balanced | 41 mm above | 86 / 92 mm | 44 mm above | 102 / 80 mm |

### The bump stops

- Front: on its bump stop the corner goes from 47 kN/m to about 140 kN/m within 5 mm, and about 185 kN/m at 10 mm. From the design height a wheel reaches it with about 1900 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 50 kN/m to about 145 kN/m within 5 mm, and about 190 kN/m at 10 mm. From the design height a wheel reaches it with about 2500 N more load than at rest (the car's own springs).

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
- Front: `9500` (Tarmac default) adds 19.0 kN/m to the spring's 40.2. `27500` (the maximum) adds 55.0.
- Rear: `13500` (Tarmac default) adds 27.0 kN/m to the spring's 41.3. `22500` (the maximum) adds 45.0.

### Weight

In a stage the car weighs about 1359 kg in all: 1129 kg of car, the fuel (its starting amount is not in the car's data) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
