---
car: "Lancia Stratos HF 1976"
game: "ACR"
save_ids: ["LanciaStratosHF"]
---

# Lancia Stratos HF 1976 — suspension numbers and troubleshooting

Car-specific knowledge for this car: its suspension in numbers, and what the numbers imply. They
are the per-car figures `setup-tuning-principles.md` → *Ride height and travel* asks for, and they
**take precedence over the general base** wherever the base gives only a rule or an estimate. The
user's own authored guidelines (global / surface / per-car) still win over this file.

Where the numbers come from (ACR 0.7): where the car rests was **measured in the running game**.
Everything else is **worked out from the game's own suspension geometry, data and code**, not
measured in the running game.

Match this file to the car the same way `onboard-car.md` step 1 matches a bundled template
(→ *Matching a car name*).

## Suspension numbers

**The design height is the Tarmac default's.** With `Adjuster Ring` `0.050` and `Spring Stiffness`
`65000` at the front, `0.065` and `42500` at the rear, every spring sits at its design length
(measured in the running game). The floor is then level, about 95 mm above the ground. The Gravel
default sits about 38 mm higher at both ends (floor level, about 132 mm).

| | Front | Rear |
|---|---|---|
| **F**, the force each spring carries at rest | 3250 N | 2760 N |
| Ride height gained per `0.001` of ring | 1.7 mm | 1.0 mm |
| Room before the bump stop, at the design height | 26 mm | 56 mm |
| Room before the droop stop, at the design height | 88 mm | 86 mm |
| Wheel travel between the two stops (fixed) | 114 mm | 142 mm |

"Room" is wheel travel. A car sitting `h` mm above the design height has `h` mm more room before
the bump stop and `h` mm less before the droop stop.

### The ring that puts each spring at the design height

One row per legal `Spring Stiffness`. The ring is `F ÷ spring`, already worked out.

| Front spring | Front ring | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `35000` | `0.093` | 12.3 kN/m | 1.28 Hz |
| `42500` | `0.076` | 14.8 kN/m | 1.40 Hz |
| `50000` | `0.065` | 17.3 kN/m | 1.52 Hz |
| `57500` | `0.057` | 19.8 kN/m | 1.62 Hz |
| `65000` | `0.050` | 22.3 kN/m | 1.72 Hz |
| `72500` | `0.045` | 24.8 kN/m | 1.81 Hz |
| `80000` | `0.041` | 27.3 kN/m | 1.90 Hz |

| Rear spring | Rear ring | Rate at the wheel | Ride frequency |
|---|---|---|---|
| `12500` | `0.221` | 13.9 kN/m | 1.14 Hz |
| `20000` | `0.138` | 20.8 kN/m | 1.40 Hz |
| `27500` | `0.100` | 27.7 kN/m | 1.61 Hz |
| `35000` | `0.079` | 34.5 kN/m | 1.80 Hz |
| `42500` | `0.065` | 41.5 kN/m | 1.97 Hz |
| `50000` | `0.055` | 48.4 kN/m | 2.13 Hz |
| `57500` | `0.048` | 55.3 kN/m | 2.28 Hz |

The rate and the frequency are at the design height. The rate is a little above `spring ×
(motion ratio)²` (motion ratio: 0.58 front, 0.96 rear), because the lever itself changes as the
wheel moves. The ride frequency is the one number that can be compared front to rear. The spring
numbers cannot: the front spring works through a lever, the rear one sits on a strut.

**How to use the table** (per axle):

1. Find the row of the setup's `Spring Stiffness`.
2. `height offset = the setup's Adjuster Ring − the table's ring`.
3. Multiply by 1.7 (front) or 1.0 (rear), then by 1000: that many mm above (+) or below (−) the
   design height.
4. Room before the bump stop = 26 (front) or 56 (rear) plus that number. Room before the droop
   stop = 88 (front) or 86 (rear) minus it.

Examples, front axle:
- Gravel default, ring `0.115` with spring `35000`: `0.115 − 0.093 = +0.022` ⇒ +37 mm ⇒ 63 mm
  before the bump stop, 51 mm before the droop stop.
- Tarmac default with the spring one step softer (`57500`) and the ring left at `0.050`:
  `0.050 − 0.057 = −0.007` ⇒ −12 mm ⇒ 14 mm before the bump stop.
- Two steps softer (`50000`), ring still `0.050`: `0.050 − 0.065 = −0.015` ⇒ −26 mm ⇒ nothing
  left: the car rests on its front bump stops.

**To change a spring and keep the height:** take the new spring's ring from the table and add the
old setup's height offset to it.

### The bump stops

- On its bump stop the front corner goes from 22 kN/m to about 150 kN/m within 5 mm, and about
  200 kN/m at 10 mm. The rear goes from about 49 kN/m (its rate rises a little on the way there)
  to about 240 kN/m within 5 mm.
- At the design height a front wheel reaches its stop with about 600 N (60 kg) more load than at
  rest. A rear wheel needs about 2500 N more.
- The front stop is unusually close: 15 mm from the damper's design position. On the eleven other
  cars whose front suspension was read from the game files it is 40 to 110 mm.

### Camber and toe against height

The `Camber` and `Toe` settings are what the wheel has at the design height. Add this table for
any other height:

| The car sits | Front camber | Front toe, per wheel | Rear camber |
|---|---|---|---|
| 40 mm higher | 1.1° less negative | 1.4° toe-in | 0.7° less negative |
| 30 mm higher | 0.9° less negative | 1.0° toe-in | 0.5° less negative |
| 20 mm higher | 0.6° less negative | 0.6° toe-in | 0.3° less negative |
| 10 mm higher | 0.3° less negative | 0.25° toe-in | 0.15° less negative |
| at the design height | as set | as set | as set |
| 10 mm lower | 0.35° more negative | 0.2° toe-out | 0.1° more negative |
| 20 mm lower | 0.75° more negative | 0.3° toe-out | 0.2° more negative |

- Rear toe moves by less than 0.1° over this range: ignore it. The car has no `Toe Rear` setting.
- `Toe Front`: `0.0001` = 0.05° per wheel. The whole range, ±`0.001`, is ±0.49°. Positive = toe-in.
- Example, the Gravel default (front 37 mm above the design height, `Camber Front` `-2.5`,
  `Toe Front` `0`): the real front camber is about −1.4°, and each front wheel toes in about 1.3°.
  The toe setting cannot cancel that: at `-0.001` (full toe-out) about 0.8° of toe-in is left.

### Anti-roll bars

In roll each bar adds twice its value to each wheel's rate:
- Front: `3250` (Tarmac default) adds 6.5 kN/m to the spring's 22.3. `7500` (the maximum) adds 15.
- Rear: `2500` (Tarmac default) adds 5 kN/m to the spring's 41.5. `9250` (the maximum) adds 18.5.

### Weight

In a stage the car weighs about 1037 kg in all: 822 kg of car, 34 kg of fuel (46 litres) and about
181 kg of crew. The springs carry that, not the dry weight.

## What the numbers imply

**Worked out from the numbers above, not yet confirmed by driving.** Use these as extra candidate
causes when the driver reports the matching symptom. They do not replace the fix-order ladder
(`driving-feedback-interview.md` → *Fix-order ladder*).

### Front bangs or goes suddenly harsh, or pushes wide, over compressions or under hard braking

**Why:** the front has little room before its bump stop: 26 mm at the Tarmac default's height, and
about 600 N of extra load per wheel is enough to use it up. Hard braking on tarmac likely does.
Any change that lowers the front makes it worse: a lower ring, or a softer front spring with the
ring left where it was (see the examples above).

**What to try:** raise the front ring. Each `0.001` gives 1.7 mm more room. When you soften the
front spring, always take the new ring from the table first. After raising, put the alignment
back: 10 mm higher at the front is about `-0.3` on `Camber Front` and `-0.0005` on `Toe Front`.

### After raising the car for gravel or snow, turn-in feels lazy and the front pushes

**Why:** height alone gives the front wheels toe-in and takes camber away (table above). At the
Gravel default's height that is about 1.3° of toe-in per wheel and 1.1° less negative camber.

**What to try, in this order:**
1. `Toe Front` toward toe-out (negative), as far as `-0.001`.
2. More negative `Camber Front`. The Gravel default's `-2.5` is only about −1.4° real.
3. If the stage allows it, a slightly lower front: 10 mm lower takes away about 0.3° of toe-in and
   gives back 0.3° of camber, at the cost of 10 mm of room before the bump stop.

Keep every value within the car's legal range and steps.
