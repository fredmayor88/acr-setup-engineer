# Car setup tuning principles (base layer)

The reasoning base for `build-setup`. These are **physics effects and consensus heuristics**
for Assetto Corsa Rally (ACR), independent of any specific car — only the legal *ranges*
differ per car (those come from the car's catalog). Synthesised from the in-game
descriptions and several community tuning guides, critically filtered for physical soundness;
how the suspension settings work is read from the game's own code (*Parameters → Suspension*).

## How this fits together (layers & precedence)

This file is the **shipped base**. Two bundled layers sit above this file, then the user's own
preferences in **Notion**; each **overrides** what sits below it. When `build-setup` reasons about
a setup, it combines these layers, in increasing priority:

1. **Base principles** (this file)
2. **Game version notes** (`game-versions/<version>.md`, found with
   `python scripts/load_game_version_notes.py`) — bundled, override this file for the rules they name
3. **Bundled car troubleshooting** (the matching file in `car-troubleshooting/`, if one exists) —
   bundled, override this file for the symptoms they name
4. **Global user guidelines** (Notion: `ACR Setup Engineer / Tuning guidelines`)
5. **Surface section** of that same page (its "Per surface" subsection matching the build
   surface) — not a separate page
6. **Per-car guidelines** (the car's `Guidelines` page)

The **setup's own driving intent** (what the driver wants from *this* build — rotation,
stability, braking, bumps, conditions) is the most specific layer of all, supplied with the build
request and recorded only in the setup's page body — see `build-setup.md`.

**Location/stage facts (surface, corners, length, character) are not a guideline layer** — they
are objective inputs read from the shared `Locations` catalogue (`notion-structure.md`), the same
way a car's identity facts (drivetrain, weight) are objective inputs. They never carry tuning
advice.

More specific is the **default lean**, not an automatic override: when two authored layers
**materially contradict** on the same parameter, `build-setup` does not silently pick one — it
**surfaces the conflict and asks the user** which to follow before choosing a value.

### Drivetrain tags
Every guideline below is tagged with the drivetrain(s) it applies to. `build-setup` must know
the car's drivetrain and apply only matching lines.

- `[All]` — universal physics, applies to every car.
- `[FWD]` — front-wheel drive.
- `[RWD]` — rear-wheel drive.
- `[AWD]` — all-wheel drive.
- Combos like `[RWD/AWD]` apply to both.

A tagged line never contradicts an `[All]` line; where drivetrains diverge there are separate
tagged lines.

## Workflow / methodology

1. `[All]` **Pick the tyre first** — match it to the surface/conditions (see *Tyres*). This is
   the single biggest grip decision; everything else fine-tunes around it.
2. `[All]` **Read the car** — note engine position and weight bias. The heavier axle can take
   more brake bias and wants slightly more spring/damper support.
3. `[All]` **Set up for *survival* before *balance*** — first make the car safely handle the
   surface (no bottoming out, no floatiness over bumps), *then* tune the under/oversteer balance.
4. `[All]` **Start soft** — a softer car is more predictable; stiffen toward responsiveness.
5. `[All]` **Change a few things at a time, biggest lever first** — work the fix-order ladder:
   **tyre type → differential (preload → ramps → plates) → suspension (ride height → springs) →
   ARBs → dampers → alignment (camber, toe) → brake bias** (and brake hardware when braking is
   the complaint). Tuning everything at once hides cause and effect, and fine-tuning alignment
   while the diff is wrong wastes the run. **Tyre pressure sits outside the ladder** (see *Tyre
   pressure* below) and **gearing is a parallel track**. The full ladder, with the diagnostic
   questions that feed it, lives in
   [driving-feedback-interview.md](driving-feedback-interview.md) — and **what the driver actually
   reports always takes priority over this default order**.
6. `[All]` **Step size by surface** — on gravel/snow (soft setups) small clicks are barely
   felt, so move in bigger steps; on tarmac, small changes matter, so move precisely.
7. `[All]` **Learn by repetition** — running the same stretch repeatedly teaches how each
   change feels far better than chasing a single stage.

## Balance cheat-sheet (which way to push)

| Want | Front | Rear |
|---|---|---|
| Less understeer / more rotation | softer spring, softer ARB, slight toe-out, lower tyre pressure | stiffer spring, stiffer ARB |
| More stability / less oversteer | stiffer spring, stiffer ARB | softer spring, softer ARB, more toe-in |
| More braking rotation | — | shift brake bias rearward |
| More braking stability | shift brake bias forward | — |
| More on-power traction, on grip `[RWD/AWD]` | — | more LSD lock (lower power-ramp angle / more plates / more preload) |
| More on-power rotation, on grip `[RWD/AWD]` | — | less LSD lock (higher power-ramp angle) |
| Rear feels loose/wandering through throttle modulation at/over the limit (e.g. drifting on low grip) `[RWD/AWD]` | — | more LSD lock — **preload first** (raise preload), then more power-ramp lock if still loose. Do not reduce lock — see *Differential (LSD)* below |
| More corner-entry rotation | — | higher coast-ramp angle / less preload |

General rule `[All]`: **stiffer where you want less grip/more response; softer where you want
more grip/compliance.** Front and rear changes push the balance in opposite directions.

Two mental models worth keeping:
- **Spring vs. damper** `[All]`: a *spring* reacts to **position** (how compressed it is), a
  *damper* reacts to **speed** (how fast it's compressing). So tune steady-state roll/dive with
  **springs/ARBs**, and the *speed* at which the car rolls/pitches with **dampers**.
- **"Weight = responsibility"** `[All]`: under braking, weight shifts to the **front**, so the
  front governs corner **entry**; on power, weight shifts **rear**, so the rear governs **exit**.
  Tune the loaded end for the phase you want to fix.

## Weight bias (engine layout)

The car's **engine layout** and **weight bias** are recorded as identity facts on its Notion page
(`Engine layout`, `Weight bias`, `Weight` — see `onboard-car.md`). Read them before balancing; they
set the car's *natural* tendency, which the rest of the setup works with or against. If a field is
blank or `couldn't determine`, infer the bias from drivetrain + engine layout, or proceed
drivetrain-only.

- `[All]` **Rear-biased / mid- or rear-engine** (e.g. the heavier axle is the rear): expect easy
  **throttle-on oversteer** and **lift-off rotation**. Lean the setup toward **rear stability** —
  the rear can take more spring/ARB/damper support and the heavier rear axle tolerates **more rear
  brake bias** than a front-heavy car. Don't over-soften the rear chasing rotation it already has.
- `[All]` **Front-biased / front-engine** (typical FWD, and front-engined RWD/AWD): expect
  **understeer** (power understeer on FWD). **Free the front** (softer front ARB/spring, a touch
  more front brake, slight front toe-out); watch for **lift-off snap** if the rear is left too
  stiff. The heavier front axle can carry **more front brake bias**.
- `[All]` **Balanced / ~50/50** (often mid-engine): a **neutral baseline** — smaller corrections
  needed in either direction; trust the symmetric defaults and tune to the stage.
- `[All]` **Weight magnitude is a secondary cue**: a **heavier** car wants slightly **more
  spring/damper support** (to avoid bottoming and floatiness); a **lighter** car can run softer and
  reacts faster to small clicks. Treat this as a tiebreaker, not a primary lever.

## Tuning by drivetrain

### `[FWD]`
The driven wheels both steer and pull, so FWD naturally **understeers** (engine/gearbox mass
over the front). To add rotation: **softer front / stiffer rear** springs and ARBs; some
**rear toe-out** and lift-off help rotate the car; the handbrake is a key rotation tool. The
**front diff** is safe to lock for traction (a heavily locked front mainly adds understeer).
Keep the **driven (front) axle softer** than the rear.

### `[RWD]`
Prone to **power-oversteer / snap**. A safe base is **stiffer front / softer rear** to maximise
traction on the driven rear and calm the snap. Main rotation levers are the **LSD power ramp /
preload** and throttle discipline; rear **toe-in** stabilises the exit. On low grip, **longer
gears** and a **softer engine map** tame the snap. Keep the **driven (rear) axle softer**.

### `[AWD]`
Both pushes and pulls, so **front/rear spring balance matters less** — you steer with throttle
and tune the **differentials**. The **centre diff** sets the front/rear torque split: bias it
**rearward for more rotation / less understeer**, forward for stability. Keep the **front diff
fairly open** so the nose rotates under power; tune the **rear ramp/preload** for the amount of
kick-out you want. Deliberately unbalancing F/R springs is a *fine-tuning* move, not the base.

## Parameters

### Tyres `[All]`

**Tyre type — choose first.** Match the tyre to the surface and conditions; it dominates grip.
ACR offers 10 compounds (see the verbatim in-game text under *Wheels → Tyre Type* in
[parameter-reference-template.md](parameter-reference-template.md)). Pick the **surface** first
(Tarmac vs Gravel vs Snow), then the **compound/condition**:

- **Compound — Soft / Medium / Hard** (same trade-off on both Tarmac and Gravel): **Soft** gives
  the most grip and shortest braking but overheats and wears fastest → short/technical stages,
  cool conditions, or when you can change tyres often. **Medium** is the all-rounder → moderate
  or fast-flowing stages and multi-stage legs. **Hard** has the lowest grip but best durability
  and likes heat → long/abrasive/hot stages or long legs between tyre changes. In cold temps Hard
  struggles to switch on.
- **Tarmac Wet (Rain)** — wet tarmac; soft rain compound, **overheats fast on dry/abrasive**
  surface. Use only when wet is forecast or wet stages outnumber dry in the leg.
- **Tarmac Winter** — Monte-Carlo-type variable conditions; very soft, spans cold-dry → wet →
  light snow. Wears quickly if the stage is mostly dry tarmac.
- **Tarmac Snow** — 2 mm metal studs; compact snow/ice with **little exposed tarmac** (studs
  grind away on bare tarmac).
- **Snow (Studs)** — 7 mm studs, narrow; full snow stages (e.g. Sweden). Carves through snow but
  overheats/wears very fast above freezing. Snow-stage only.

You can **mix tyres per corner** (e.g. a diagonal Winter / Tarmac-Snow split) for mixed loops.
**Width/construction**: narrow/studded tyres **cut into** snow/ice to reach grip beneath and
reduce float; wider tyres give more contact on firm ground and better straight-line traction.

**Tyre pressure.** Lower pressure → bigger contact patch → more grip, and on gravel it lets the
tyre absorb rocks rather than skip; too low → excessive deformation/slip-angle (especially
rear). Higher pressure → smaller contact patch (front high pressure adds understeer) but a more
precise, stable response. Pick per surface and per axle from these trade-offs, then balance by
feel — there is no default direction. **Do not default to low pressures.**

**Pressure is not a ride-height or suspension lever.** The game's tyre data gives each tyre a
vertical stiffness that rises with pressure (about 3% per psi), but the tyre is many times stiffer
than the suspension and its squash changes by well under a millimetre per psi. Set height with
the ring and the spring (*Suspension → Ride height and travel*), never with pressure.

**Target pressure is a game-version fact, not physics.** How the game's tyre model heats, wears
and reads pressure changes between releases, so the pressure to aim at and how to reach it come
from the **game version notes** (`python scripts/load_game_version_notes.py`, the layer right
above this file). When the notes give a rule for the build surface, that rule is the anchor for
`Pressure Front` and `Pressure Rear`. When they give none for the surface: with a bundled or
captured default, **hold the default's pressures** and move them only on a reported pressure
symptom; with no default, start in the upper half of the surface's legal range and adjust from
feedback. Never adjust pressure as part of routine balance tuning — use the balance levers.

### Gearbox

**Gear set** `[All]` — selects a ratio family: lower/closer ratios for high-traction surfaces,
higher/wider lower ratios for loose terrain (more wheel torque/control). Sets may differ in
gear count.

**Primary gear** `[All]` — the final-drive pair. Shorter (more reduction) = quicker
acceleration and keeps the engine **in its torque band**, but lower top speed and more
wheelspin risk; longer = higher top speed, gentler delivery. Aim so that **after an upshift the
revs land near the car's torque peak** — chasing redline misses the torque. It doesn't matter
if you never reach top gear; what matters is staying in the power band. Make gears long enough
not to sit on the limiter down long straights.

**Low grip inverts the goal** `[All]` — on loose, wet, or icy surfaces the aim is often the
*opposite* of the dry-tarmac one: deliberately **longer** gears so the engine sits at **lower revs**
and delivers torque gently, instead of optimising to sit in the power band. Wheelspin costs more
than the torque gained. Pair with a softer engine map. Don't let a "redlining on the straight"
answer drag a slippery-stage setup toward shorter gears — resolve the two separately (the gearing
sub-interview in [driving-feedback-interview.md](driving-feedback-interview.md) asks about them
separately for exactly this reason).

Drivetrain notes: `[RWD]` on low grip, **longer gears** soften torque delivery and tame
snap-oversteer for less countersteering. `[FWD]` the extra front pull just adds mild,
controllable understeer.

### Suspension

#### Ride height and travel — how the game works them out `[All]`

Read from the game's own suspension code and checked in the running game on one car (game
version notes → *Suspension mechanics*). The code is the same for every car; only the numbers
differ per car, and every bundled car's numbers are in its `car-troubleshooting/` file.

**What the game does**

1. Every car has a **design height**: the height its suspension is drawn at in the game files. The
   adjuster ring, the stops, camber and toe are all measured from it.
2. At rest each spring carries a fixed force, **F**: that corner's share of the car's weight (with
   fuel and crew aboard), through the suspension's lever. A spring carrying F is squashed by
   `F ÷ Spring Stiffness`.
3. **The `Adjuster Ring` is the spring's seat.** Its value (metres) is how far the spring is
   squashed when the car sits at its design height. The game adds it to the spring and to nothing
   else.
4. **The damper, the bump stop and the droop stop do not move with the ring.** The stops sit at
   fixed points of the suspension's stroke, so the wheel travel between them is fixed for the
   car. **No setting adds travel.** A bump stop is a rubber block: on the damper on most cars, on
   a point of its own on a few. A droop stop is a small rubber on the damper, or on a few cars a
   strap that goes tight.
5. **The car does not have to rest at its design height.** It rests where its springs hold its
   weight. On most cars the default setups put it within a few millimetres of the design height
   (the Tarmac default) or well above it (the Gravel default). The car's file says where each
   default sits.

**The height offset — one number per axle**

`height offset = Adjuster Ring − F ÷ Spring Stiffness` (metres, measured at the spring)

- `0`: the car sits at its design height. Positive: above it by that much. Negative: below it.
- Two setups of the same car with the same height offset sit at the same height.
- At the wheel the change is the same or bigger: `× 1` where the spring sits at the wheel (a
  strut), more where it works through a lever (`× 1.7` on the Lancia Stratos's front).
- Example (Stratos front, F = 3250): the Tarmac default, ring `0.050` with spring `65000`, gives
  `0.050 − 0.050 = 0`. The Gravel default, `0.115` with `35000`, gives `0.115 − 0.093 = +0.022`:
  22 mm higher at the spring, 37 mm higher at the wheel.

**Where F comes from** (one value per axle)

- **A bundled car**: its `car-troubleshooting/` file has a *Suspension numbers* section. Use the
  F given there, and its table of the ring for each spring. On the Lancia Stratos F is measured in
  the running game. On every other car it is worked out from the game's files and the car's
  weight: say so when the user asks how sure a number is.
- **A car with no such file** (a screenshot car): **estimate** it. `F = Spring Stiffness ×
  Adjuster Ring` of its stored **Tarmac** default. This assumes that default sits at the design
  height, which is close on most cars and wrong on a few, so tell the user the result is an
  estimate.
- A car with no `Spring Stiffness` setting: only the ring moves the height, 1 for 1 at the spring.
  No F is needed.

**Rules**

1. **`Adjuster Ring` and `Spring Stiffness` are one decision per axle.** The same weight squashes a
   softer spring more, so a softer spring makes the car sit **lower** and a stiffer one **higher**.
   Never change a spring without setting that axle's ring in the same step.
2. **To keep the height when the spring changes**, keep the height offset:
   `new ring = old ring + F ÷ new spring − F ÷ old spring`. Softer spring ⇒ the ring goes up.
   Example with F = 3250: spring `65000` → `57500`, ring `0.050` ⇒
   `0.050 + 0.0565 − 0.0500 = 0.0565`, so `0.057`.
3. **To raise or lower the car on purpose**, apply rule 2 first, then add or take off ring: `0.001`
   is 1 mm at the spring, and 1 mm or more of ride height.
4. **Never read the ride height off the ring alone.** A big ring on a soft spring and a small ring
   on a stiff spring can sit at the same height (Stratos front: `0.093` with `35000` and `0.050`
   with `65000`). Compare **height offsets**: against the bundled default for the surface, or
   against the setup you start from.
5. **Raising the car moves travel from droop to bump; lowering moves it back.** Higher: more room
   before the bump stop and more ground clearance, but the wheels reach the droop stop sooner over
   crests and holes, the centre of gravity is higher and the car rolls more. Lower: the reverse,
   with less room before the bump stop.
6. **A corner on its bump stop is no longer on its spring.** The rubber gets steeply stiffer as it
   is squashed: within a few millimetres the corner is several times stiffer (Stratos front: from
   23 to over 120 kN/m in 5 mm). The rubber's own push stops rising once it is squashed to 70 % of
   its length, and at 85 % the game makes the corner rigid. The driver feels a bang or a sudden harshness, and that axle loses
   grip: front on its stops ⇒ understeer, rear ⇒ oversteer. Suspect it when a setup's height offset
   is well below the default's for the surface, or when bottoming began after a spring was
   softened: **raise the ring first, before touching the dampers.**
7. **A height change also changes camber and toe** (*Wheels — alignment* below): re-check both
   after it.

**Adjuster ring** `[All]` — the spring's seat, in metres (`0.001` = 1 mm); what it does and the
rules for it are in *Ride height and travel* above. Higher = the car sits higher: more clearance
and more room before the bump stop, but less droop travel, a higher CoG, more roll, a
softer/less-responsive feel. Lower = lower CoG, less roll, sharper response, but less room before
the bump stop. It changes neither the spring's stiffness nor the total travel. **Never bottom
out** — a corner on its bump stop is close to rigid and the car skips.

**Spring stiffness** `[All]` — sets suspension frequency and bump absorption. Softer = more
absorption, predictability, and grip on rough ground, but more body movement/oscillation and
bottoming risk; stiffer = responsive, less roll, but on rough terrain it skips and loses
contact. Stiffer **front** → understeer; stiffer **rear** → oversteer (and vice-versa). A
slightly higher rear frequency helps the rear track the front over bumps.
- `[All]` **A spring change moves the ride height** — set the ring with it (*Ride height and
  travel*, rules 1–3).
- `[All]` **The number is the spring's own rate, not the rate at the wheel.** The wheel feels about
  `stiffness × (motion ratio)²`, and the motion ratio differs per axle and per car (Stratos: front
  0.58, so `65000` at the spring is 22 kN/m at the wheel; rear 0.96, so `42500` is 39 kN/m).
  **Never compare a front spring number with a rear one, or one car's with another's.** Compare
  each axle with its own default ("one step softer than the default").
- `[All]` A spring pushes its wheel down only over its own squash (`F ÷ stiffness`); no car in the
  game has a working helper spring. So a stiffer spring stops pushing earlier in droop, and the
  wheel leaves the ground sooner over crests.
- `[FWD/RWD]` lean the **driven axle softer**: move it softer from its own default before the
  other axle. The two numbers cannot be compared directly (see above).
- `[All]` the **heavier (engine) axle** wants slightly more stiffness as a helper to damping.
- `[All]` pair height with stiffness: "raise + soften" for rough/cut stages, "lower + stiffen"
  for smooth tarmac. Softening alone already lowers the car, so "raise + soften" means the ring
  goes up by rule 2 **plus** the extra height.

### Dampers

Four settings = compression (**bump**) and extension (**rebound**), each **slow** and **fast**.
`[All]` **Slow** = chassis movements from driver inputs (braking dive, cornering, gentle
surface changes); **fast** = wheel movements from terrain (bumps, kerbs, jumps, vibration).
Bump is usually set lower than rebound (the spring already resists compression).

`[All]` **Damper values are at the damper, not at the wheel.** Like the spring's, they work
through the suspension's lever, which differs per axle and per car. Don't compare a front damper
number with a rear one; compare each axle with its own default. The adjuster ring does not move
the damper or its stops (*Ride height and travel*).

- **Slow bump** ↑ → slows body movement for control; too high feels unresponsive and "pumps".
- **Slow rebound** ↑ → controls body motion/stability after inputs; too high stops the
  suspension extending fast enough to keep grip.
- **Fast bump** ↑ → calms compression over bumps; too high makes hits harsh and the car skip.
- **Fast rebound** ↑ → controls wheel oscillation after bumps; firmer on smooth ground but
  reduces ground-contact time on rough surfaces.

`[All]` **Bump/Rebound transition** — the blend point (in m/s of *suspension* speed, not car
speed) between slow and fast damping; it's a gradient, not an on/off switch. Higher transition
keeps more high-speed damping engaged → more stability but **more tyre-contact loss** on rough
ground.

Practical:
- `[All]` Exit understeer → stiffen **rear slow bump** (slows the rearward weight transfer so
  the nose doesn't lift/unload). Exit oversteer → soften **rear slow bump** (let the rear squat
  and load up). (Diff lock and throttle also drive exit balance — account for them.)
- `[All]` Floaty car / tyre-contact loss on bumpy stages → **reduce rebound** (and overall
  damping) so the wheel snaps back onto the surface. Remember: every stability gain costs some
  ground contact.

### Axles — anti-roll bars (ARB) `[All]`

An ARB ties the two wheels on an axle and twists to resist body roll. Stiffer reduces roll and
keeps camber but increases lateral load transfer (less grip on that axle). Stiffer **front** →
understeer; stiffer **rear** → oversteer. On loose/rough surfaces keep ARBs **soft** so each
wheel can follow the terrain independently (more contact, more traction); too stiff there makes
the car skippy. Tune ARBs **after ride height and springs are settled, before the dampers** — they
are a fine-rotation lever, not a survival one (see the fix-order ladder under *Workflow /
methodology*).

**How the game works the bar out** (game version notes → *Suspension mechanics*): it is a spring
between the two wheels of the axle, acting straight at the wheels:
`force = ARB stiffness × the height difference between the two wheels`. What follows:
- **The number is already a rate at the wheel** (N/m), with no lever in between. So, unlike spring
  numbers, a front and a rear ARB number are in the same unit and can be set side by side.
- **In roll the bar adds `2 × its value` to each wheel's rate** (the two wheels move opposite
  ways, so the difference is twice one wheel's travel). Over a one-wheel bump it adds `1 ×`.
- **Next to the springs it is usually the smaller part**, which is why it is a fine lever (Stratos
  Tarmac default: the front bar is about a quarter of the front's roll stiffness, the rear bar
  about a tenth). `0` = no bar: the two wheels are independent.

### Differential (LSD)

ACR uses a **ramp** system. `[All]` **Lower ramp angle = more lock** — so a **30°** ramp locks
more than a **45°** ramp; the lower number is the more aggressive/locked setting. The **power
ramp** acts under acceleration (exit), the **coast ramp** under deceleration/lift (entry). More
lock = more traction and stability but less turn-in (it forces both wheels toward the same
speed); more open = better cornering but less drive on low grip. **Preload** = a baseline lock
present before any wheel-speed difference (proactive traction on loose patches). **Plates** scale
the locking strength (more plates = stronger lock).

`[RWD/AWD]` **On-power lock vs. rotation flips with grip regime — don't apply one rule blind.**
- **On grip (tarmac, good traction):** more rear power lock ties the wheels into one unit and
  raises total rear thrust, so it's easier to break the whole rear loose → **more lock = more
  power-oversteer / snap**; less lock = calmer, more controllable power delivery. This is the
  regime the in-game **Plates** description and the RWD note below speak to.
- **At or beyond the limit (low grip — snow/ice, drifting, throttle modulation past peak grip):**
  the wheels are already slipping, so locking them ties them into one **predictable, catchable**
  slide; an **open** diff lets one rear wheel spin/grip independently of the other, which is what
  makes the rear feel loose and prone to swinging past the front. Here → **more lock = more
  stability**, less lock = more freedom/unpredictability. Don't reach for "less lock" just because
  the rear feels too free — check which regime you're in first.

**Preload vs. power ramp — match the lever to the throttle regime.** Preload is the lock present
at **low/zero torque**, so it governs **throttle transitions, on/off modulation, trailing
throttle, and proactive traction on loose patches**; the power ramp governs **sustained
acceleration**. A rear that wanders or steps out **during drift-style throttle modulation on loose
surfaces** is a **preload** problem first — raise preload before touching the power ramp. A rear
that only breaks loose under **hard, sustained** power is a power-ramp problem. If it's unclear
from the driver's description which regime applies, **ask** (modulating through a slide on snow,
or a sudden snap when the throttle is pinned on grippy tarmac?) rather than guessing a lock
direction — the correct move is opposite in each case.

**Diagnostic — "rear swings around / overtakes the front on throttle":**
- Drift-style / low grip, happens while **modulating** throttle → **raise preload** first; if
  still loose under power, **add lock** (lower the power-ramp angle). Do **not** reduce lock —
  that adds the freedom that caused the swing.
- High grip, the rear **snaps** when it suddenly bites under **hard** power → **reduce lock**
  (raise the power-ramp angle) — the opposite move.
- If the report doesn't make the regime clear, ask before recommending a direction.

**Symptoms of preload set too low** `[All]` — preload is the lock present at *zero* torque, so it
shows up wherever the wheels are barely driven:
- **Losing the rear on a hairpin exit**, especially while feathering the throttle back on — with no
  base lock the inside wheel simply spins up and the axle has nothing tying it together.
- **Rear instability in long, hard braking** — under decel the wheels need the same base lock to
  stay tied; without it the rear wanders and can try to overtake the front.
- **Wandering rear through throttle transitions** — on/off/on modulation, trailing throttle.
- **No proactive traction over loose patches** — the car scrabbles rather than pulling away.
In each case raise **preload** before touching the ramp angles. Preload set **too high**, by
contrast, makes the car reluctant to turn at low speed and gives a lock that feels binary — it
grips, then lets go, with little in between.

**Symptoms of the wrong plate count** `[All]` — plates scale how *strong* the lock is, so they set
the authority of every other diff adjustment:
- **Ramp/preload changes barely register** ("I couldn't feel any difference") → likely **too few
  plates** — there isn't enough clamping force for the ramp geometry to act on. Add plates before
  chasing ever-lower ramp angles.
- **The lock feels abrupt / binary**, grabbing and releasing with no progression → likely **too many
  plates** (often together with high preload). Reduce plates for a more progressive handover.
Rule out a step size that's simply too small for the surface first — on gravel and snow small clicks
are barely felt.

Drivetrain:
- `[RWD]` a locked rear on power, **on grip** → spin/oversteer; tune power ramp/preload for
  traction vs snap. **On low grip**, more lock instead steadies a loose/wandering rear — see the
  grip-regime note above.
- `[FWD]` a heavily locked **front** diff → understeer, but it's safe to lock for traction.
- `[AWD]` the **centre diff** splits torque front/rear: rearward bias → more rotation / less
  understeer, forward → stability. Keep the **front diff** freer for rotation; tune the **rear**
  ramp/preload for desired kick-out. (Differential ratio, where adjustable, shifts torque bias
  and final drive — compensate top speed via the gearbox.)

### Wheels — alignment `[All]`

**Camber** (negative) — compensates tyre deformation so the loaded **outer** tyre keeps a full
contact patch mid-corner. Run **more camber at the front** than the rear (the front also steers,
and carries the engine on front-engined cars); too much hurts straight-line and braking grip and
overheats the inner edge. Use **more camber on twisty stages**, less on fast/straight ones.

> **The camber setting is the camber at the design height** (game version notes → *Suspension
> mechanics*; design height: *Ride height and travel*). The game tilts the wheel by the setting on
> top of what the suspension's own geometry does, and that geometry usually adds negative camber
> as the car sits lower and takes it away as it sits higher (Stratos front: about 0.35° per
> 10 mm). So a car raised for gravel runs less negative camber than its setting says. After a
> height change, move the setting to get the real camber back.

**Toe** — front **toe-out** sharpens turn-in and helps the fronts roll into the corner when
sideways; front toe-in adds straight-line stability but resists turning (understeer). Rear
**toe-in** stabilises the exit and stops the rear getting squirrelly under power (especially
`[RWD]`); rear toe-out adds rotation/oversteer. **Don't overdo toe** — it scrubs and slows the
car. Rally default: **front toe-out + rear toe-in**.

> **The toe value is a length, not an angle.** It is how much the game lengthens or shortens the
> wheel's toe rod, in metres (`0.001` = 1 mm; game version notes → *Suspension mechanics*). What
> follows:
> - **The angle per millimetre depends on the car** (Stratos front: `0.001` = 0.49° per wheel, so
>   one step of `0.0001` = 0.05°), and so does the range (±`0.001` on some cars, ±`0.01` on
>   others). Never carry a toe value from one car to another. Judge a value against that car's
>   range and default, and remember that the same number front and rear is not the same angle.
> - **The setting is the toe at the design height.** On some suspensions a height change adds toe
>   of its own (Stratos front: about 0.25° of toe-in per wheel for 10 mm higher). After a height
>   change, re-check toe.

> **Sign in ACR:** **positive = toe-in** (wheels point inwards), **negative = toe-out**. So the
> rally default above is entered as **front negative, rear positive**; "more toe-out" means moving
> the number **down**, "more toe-in" means moving it **up**. Values are always stored and reported
> as the screen's numbers — never converted — with the direction said in words whenever toe values
> are handed to the user (`SKILL.md` → *ACR's toe sign*).

### Brakes `[All]`

**Front bias** — forward bias makes the front lock first → understeer (predictable, planted
under braking); rearward bias makes the rear lock → rotation/oversteer (and a spin if too far).
Keep front bias **≥ ~55%** so the rear doesn't step out under braking; a front-heavy car can
take more front bias. Trail-braking naturally migrates the balance rearward through the corner.

**Hardware** (where adjustable) — softer **pads** bite more; the **master-cylinder** value is
*inverse* to braking power (higher value → less line pressure → less power). If the car locks
too easily even at the right bias, fit **smaller discs / weaker pads** (front and rear equally)
to cut total braking force rather than relying on ABS — you keep more feel and control.

**Handbrake force** — rear wheels only; used to rotate the car (hairpins, tight turns). If it's
an on/off button with no modulation, **lower the force** so it doesn't spin you on every pull.

### Electronics & engine

`[All]` **ABS / TCS** — driver aids that prevent lockup / wheelspin. They reduce feel and
control, so prefer mechanical fixes (diff, toe, brake hardware) first; using them is fine if the
car came with them. **ABS** especially removes braking feel.

**Engine map** — a more aggressive map raises revs and delivers torque sooner: `[RWD]` more
nervous, `[FWD]` more stable. `[RWD]` on very low grip, a **softer map + longer gears** keeps
the rear from spinning up and constantly triggering TCS.

**Throttle map** — shapes pedal response (direct vs progressive); mostly a feel/comfort aid,
and interacts with your pedal hardware curves. Don't over-tune it.

## Surface guidance (starting bias)

- **Tarmac** `[All]`: **low and stiff**, roll-controlled; higher tyre pressure; more camber;
  brake bias forward; more power-lock for drive; minimise unnecessary sliding. Precision pays —
  small changes are felt.
- **Gravel** `[All]`: **high ride height**, soft springs/ARBs (soft front, medium-stiff rear is
  a common base), front toe-out, lower pressure, lots of travel; an **active rear diff** (more
  power lock, medium coast) with a freer front. The car should "breathe" over the surface.
- **Snow / ice** `[All]`: **very high ride height**, **very soft** ARBs both ends, soft
  dampers, lowest grip — set the car up to *survive*: more **coast lock + preload**, near-neutral
  brake bias, gentle inputs; more camber for corner traction. Studded/winter tyres are essential.
- **Bumpy surfaces (any)** `[All]`: prioritise compliance and ground contact — softer springs,
  less rebound, softer ARBs, enough ride height not to bottom — to avoid a floaty car.

> **Aero note** `[All]`: aerodynamic downforce is **negligible** in ACR at rally speeds. Set
> ride height and rake for **mechanical** reasons (CoG, weight transfer, travel, clearance), not
> for downforce.

## In-game parameter definitions (authoritative game text)

The authoritative, **verbatim** in-game descriptions of **every tunable parameter** now live in
[parameter-reference-template.md](parameter-reference-template.md) — a single source of truth that
also **seeds the user's Notion `Parameter reference` page** (see `notion-structure.md`). When you
need the exact game wording for a parameter (e.g. to quote or paraphrase what a setting does, or to
check a direction / sign convention such as toe or LSD ramp), read that file.

The notes below are **skill reasoning that extends the game text**; they stay here in the reasoning
base (the verbatim page above is user-facing and deliberately omits them).

### Master Cylinder
Cylinder diameter has **two combined effects**, so treat it as a modulation/feel lever, not a
one-way "power" knob. A **smaller** cylinder gains more leverage (it can build higher line pressure
for a given pedal force) **and** spreads a given pressure rise over **more pedal travel** — which
gives **finer modulation** and a more progressive ramp, so the brakes are less likely to snatch into
an early lock. A **larger** cylinder does the opposite: it packs the pressure range into a shorter,
twitchier bit of travel. So on loose / low-grip surfaces where locking early is the problem, the
usual answer is a **smaller** cylinder for controllable, progressive braking; a larger cylinder can
suit high-grip tarmac where you want a shorter, firmer pedal. Move front and rear together to keep
brake bias put. **A car-specific troubleshooting file, where one exists, takes precedence over this
general guidance** for the concrete symptom it names (see `car-troubleshooting/`).

### Discs / Calipers
**Caliper is the higher-impact lever — choose it first.** Piston area has a large effect on brake
force (e.g. a 4-piston vs a 2-piston caliper changes the achievable braking sharply), so pick the
caliper that best suits the braking demand for the surface and intent, then choose the disc size for
brake torque / cooling / modulation. Because the game gates the **available** calipers by the
**selected disc**, the disc+caliper pair you recommend may not be co-selectable in-game. When that
happens, **keep the recommended caliper and use the closest available disc size** — the caliper
carries the bigger braking effect, so it's the one to preserve.

## Sources & version caveats

Synthesised from the in-game setup descriptions and community guides (several YouTube tuning
tutorials covering springs/dampers/ARBs, differentials, and full-car ACR/WRC walkthroughs) plus
written guides: Sportskeeda (tyre-choice and per-stage setups), OverTake (Monte-Carlo snow
tips), and BoxThisLap (v0.4 Impreza setup). Advice was filtered for physical soundness;
single-creator opinions and non-handling tips were dropped.

The suspension mechanics (*Ride height and travel*, how the anti-roll bar is worked out, what the
camber and toe settings are) are not from guides: they were read from the game's own code and
data, and where the car rests and the toe sign were also measured in the running game. The game
version notes → *Suspension mechanics* say what was checked and how.

**Build-dependent — re-confirm after ACR updates:** compound **behaviour**, the tyre
**heating/pressure** model, **bump/rebound transition** behaviour, and the suspension mechanics
above. ACR's tyre/physics model changes between builds.
