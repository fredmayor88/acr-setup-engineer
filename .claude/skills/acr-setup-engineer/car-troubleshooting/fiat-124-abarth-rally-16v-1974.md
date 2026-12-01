---
car: "Fiat 124 Abarth Rally 16V 1974"
game: "ACR"
save_ids: ["Fiat124Abarth"]
---

# Fiat 124 Abarth Rally 16V 1974 — suspension numbers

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
| **F**, the force each spring carries at rest | 4860 N | 2240 N |
| Ride height gained per `0.001` of ring | 1.7 mm | 1.1 mm |
| Room before the bump stop, at the design height | 26 mm | 45 mm |
| Room before the droop stop, at the design height | 49 mm | 64 mm |
| Wheel travel between the two stops (fixed) | 75 mm | 109 mm |
| Bump stop / droop stop | a rubber block / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `52000` | `0.093` | 17.1 kN/m | 1.23 Hz |
| `130000` | `0.037` | 42.7 kN/m | 1.95 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `32500` | `0.069` | 25.0 kN/m | 1.78 Hz |
| `50000` | `0.045` | 38.4 kN/m | 2.20 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 4 mm below | 21 / 51 mm | at it | 46 / 63 mm |
| Gravel · Balanced | 26 mm above | 46 / 23 mm | 34 mm above | 81 / 30 mm |

### The bump stops

- Front: on its bump stop the corner goes from 49 kN/m to about 85 kN/m within 5 mm, and about 85 kN/m at 10 mm. From the design height a wheel reaches it with about 1200 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 43 kN/m to about 105 kN/m within 5 mm, and about 110 kN/m at 10 mm. From the design height a wheel reaches it with about 1850 N more load than at rest (the car's own springs).

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber | Rear toe, per wheel |
|---|---|---|---|---|
| 40 mm higher | 0.1° less negative | 0.75° toe-in | 1.5° less negative | no change |
| 20 mm higher | 0.1° less negative | 0.30° toe-in | 0.8° less negative | no change |
| 10 mm higher | 0.1° less negative | 0.13° toe-in | 0.4° less negative | no change |
| at the design height | as set | as set | as set | as set |
| 10 mm lower | 0.1° more negative | 0.09° toe-out | 0.4° more negative | 0.03° toe-in |
| 20 mm lower | 0.2° more negative | 0.14° toe-out | 0.7° more negative | 0.08° toe-in |

- `Toe Front`: `0.0001` = 0.04° per wheel. The whole range, ±`0.001`, is ±0.40°. Positive = toe-in.
- The car has no `Camber Front` setting: the front wheels have -1.4° at the design height.
- The car has no `Camber Rear` setting: the rear wheels have -2.7° at the design height.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `7800` (Tarmac default) adds 15.6 kN/m to the spring's 43.0. `7800` (the maximum) adds 15.6.
- Rear: `3830` (Tarmac default) adds 7.7 kN/m to the spring's 38.4. `5000` (the maximum) adds 10.0.

### Weight

In a stage the car weighs about 1106 kg in all: 861 kg of car, 15 kg of fuel (20 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
