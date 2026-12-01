---
car: "Lancia 037 Evoluzione 2 1984"
game: "ACR"
save_ids: ["LanciaRally037Evo2"]
---

# Lancia 037 Evoluzione 2 1984 — troubleshooting

Curated, car-specific symptom→fix knowledge for this car. These entries **take precedence over the
general base** (`setup-tuning-principles.md`) where they address a concrete symptom; the user's own
authored guidelines (global / surface / per-car) still win over this file.

Match this file to the car the same way `onboard-car.md` step 1 matches a bundled template
(→ *Matching a car name*).

## Brakes lock very easily as soon as braking starts / poor brake modulation

**Symptom:** the brakes snatch into a lock almost the instant you touch the pedal — there's very
little usable travel between "braking" and "locked," so trail-braking and threshold braking feel
impossible.

**Fix:** step **both** `Front Cylinder` and `Rear Cylinder` to a **smaller** diameter — move down the
discrete list (`15.88, 17.46, 17.78, 19.05, 22.23`) toward `15.88`. Change **both by the same number
of steps** so the front/rear balance (`Front Bias`) stays where it was; you're softening the *overall*
brake response, not shifting bias. If one step isn't enough, keep stepping both down together.

**Why:** a smaller brake cylinder does two things at once —
- **More leverage** — it can build higher line pressure for a given pedal force, and
- **More travel per unit pressure** — a given rise in pressure now takes more pedal movement.

The second effect is what fixes the symptom: with more pedal travel mapped to the same pressure
range, the brakes ramp up **progressively** and give you far finer modulation, instead of jumping
from nothing to locked in a sliver of travel. Larger cylinders do the opposite — they pack the whole
pressure range into a short, twitchy bit of travel, which is what makes the 037 so easy to lock early.

Keep every value within the car's discrete steps.

## Suspension numbers

The per-car figures `setup-tuning-principles.md` → *Ride height and travel* asks for. **Worked
out from the game's own suspension geometry, data and code (ACR 0.7), not measured in the
running game.** The car's weight includes the crew allowance measured on the Lancia Stratos.

| | Front | Rear |
|---|---|---|
| **F**, the force each spring carries at rest | 3110 N | 2990 N |
| Ride height gained per `0.001` of ring | 1.6 mm | 1.1 mm |
| Room before the bump stop, at the design height | 125 mm | 102 mm |
| Room before the droop stop, at the design height | 94 mm | 114 mm |
| Wheel travel between the two stops (fixed) | 218 mm | 216 mm |
| Bump stop / droop stop | rubber on the damper / rubber on the damper | rubber on the damper / rubber on the damper |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

**Front springs**

| Front spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `35000` | `0.089` | 14.3 kN/m | 1.34 Hz |
| `40000` | `0.078` | 16.4 kN/m | 1.43 Hz |
| `45000` | `0.069` | 18.4 kN/m | 1.52 Hz |
| `50000` | `0.062` | 20.5 kN/m | 1.60 Hz |
| `55000` | `0.057` | 22.5 kN/m | 1.68 Hz |
| `60000` | `0.052` | 24.6 kN/m | 1.75 Hz |
| `65000` | `0.048` | 26.6 kN/m | 1.82 Hz |
| `70000` | `0.044` | 28.7 kN/m | 1.89 Hz |
| `75000` | `0.041` | 30.7 kN/m | 1.96 Hz |
| `80000` | `0.039` | 32.8 kN/m | 2.02 Hz |
| `85000` | `0.037` | 34.8 kN/m | 2.09 Hz |
| `90000` | `0.035` | 36.9 kN/m | 2.15 Hz |

**Rear springs**

| Rear spring | Ring for the design height | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `25000` | `0.120` | 19.5 kN/m | 1.35 Hz |
| `30000` | `0.100` | 23.4 kN/m | 1.48 Hz |
| `35000` | `0.085` | 27.3 kN/m | 1.60 Hz |
| `40000` | `0.075` | 31.2 kN/m | 1.71 Hz |
| `45000` | `0.066` | 35.1 kN/m | 1.82 Hz |
| `50000` | `0.060` | 39.0 kN/m | 1.92 Hz |
| `55000` | `0.054` | 42.8 kN/m | 2.01 Hz |
| `60000` | `0.050` | 46.7 kN/m | 2.10 Hz |
| `65000` | `0.046` | 50.6 kN/m | 2.18 Hz |

The ring is `F ÷ spring`, already worked out. The ride frequency is the one number that can be
compared front to rear; the spring numbers cannot. To use a table: find the setup's spring, take
`the setup's Adjuster Ring − the table's ring`, and multiply by the "ride height gained" figure
above times 1000: that many mm above (+) or below (−) the design height.

### Where the default setups sit

| Default | Front, against the design height | Front room: bump / droop | Rear, against the design height | Rear room: bump / droop |
|---|---|---|---|---|
| Tarmac · Balanced | 2 mm above | 127 / 91 mm | at it | 103 / 113 mm |
| Gravel · Balanced | 46 mm above | 171 / 47 mm | 40 mm above | 143 / 73 mm |

### The bump stops

- Front: on its bump stop the corner goes from 32 kN/m to about 175 kN/m within 5 mm, and about 215 kN/m at 10 mm. From the design height a wheel reaches it with about 3850 N more load than at rest (the car's own springs).
- Rear: on its bump stop the corner goes from 34 kN/m to about 190 kN/m within 5 mm, and about 210 kN/m at 10 mm. From the design height a wheel reaches it with about 3550 N more load than at rest (the car's own springs).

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

- `Toe Front`: `0.0001` = 0.05° per wheel. The whole range, ±`0.001`, is ±0.54°. Positive = toe-in.
- `Toe Rear`: `0.0001` = 0.03° per wheel. The whole range, ±`0.001`, is ±0.32°. Positive = toe-in.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `4000` (Tarmac default) adds 8.0 kN/m to the spring's 30.7. `7000` (the maximum) adds 14.0.
- Rear: no setting. The car's own bar adds 0.0 kN/m to the spring's 35.1.

### Weight

In a stage the car weighs about 1135 kg in all: 870 kg of car, 34 kg of fuel (46 litres) and about 231 kg of crew and equipment. The springs carry that, not the dry weight.
