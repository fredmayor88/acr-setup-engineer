# Workflow: build a setup for a stage

Generate a setup for one car on one stage and append it as a **new row** in the user's Notion
`Setups` database, with a phone-readable "Enter in-game" checklist. Every value is constrained
to the car's catalog (legal by construction). Read `setup-tuning-principles.md` (reasoning base)
and `notion-structure.md` (structure + mobile conventions) before writing.

**Baseline first — but capture and check the default before anyone drives it.** A build is anchored
on the **game's own default setup** wherever possible, in this order: the **bundled default** in
`car-setups/<slug>.yaml` for a template car (step 4's bundled-anchor branch — no Notion read, no
screenshots, on any plan); else, for a screenshot car, a **captured default** for this exact context,
whose values the build starts from and moves only what the driver's feedback justifies; else the
default path is to ask for **setup-screen screenshots of the default first**, capture it,
**sanity-check it**, and only *then* recommend driving it and interview the driver (steps 4–6) —
never the other way round. The catalog gives legal *ranges* but no sense of where inside them the
game itself sits; the anchor supplies exactly that, so every later change is a targeted fix instead
of a guess.

**ACR's defaults are not always sane.** The game sometimes hands out a setup from the wrong regime
entirely — a dry-tarmac setup for the same stage in snow conditions, say. Driving that wastes a run
and produces interview symptoms that describe the broken default rather than the car, so **step 5b
checks the default before the drive is recommended** and, when it doesn't hold up, says so and
builds a proper setup instead. All of this is a strong recommendation, **not a gate**: if the user
would rather just have a setup now, build one.

## Inputs
- **Car** (e.g. `Lancia Stratos HF`), resolved under the `ACR Setup Engineer` root. If the car
  **isn't onboarded yet**, step 0 onboards it first — automatically from a bundled template when one
  exists, otherwise by asking you to onboard via screenshots before the build proceeds.
- **Location / Stage** (both optional) — a reference into the shared `Locations` catalogue
  (`notion-structure.md` → *Locations & stages catalogue*). A build may name neither (an arbitrary
  setup with no place context, e.g. "drift setup, tarmac"), a location only, or a specific stage.
  If the named stage/location doesn't exist yet in the catalogue, ask the user for its facts
  (surface, length, key corners/speeds, character) and create it — see step 10. **Stage/location
  pages hold facts only, never driving style** — the same stage is reused, unmodified, by any
  number of setups across any cars.
- **Driving intent** — what the driver wants from *this* build (rotation, stability, braking,
  bumps, conditions). This is part of the **build request itself**, not read off a stage page —
  the same stage can back many setups with different intents. If the user doesn't give one,
  ask briefly rather than guessing.
- **Setup name** (e.g. `alsace dry fast`) — **≤15 chars**, the in-game limit; compact a longer
  proposed/requested name to fit (per `SKILL.md` core rules) and tell the user the name used.
- **Reference setup** (optional) — if the user says "build like setup X" or names a setup as a
  basis, load X's **row value properties** (per `notion-rest-read.md`) as a starting point, and
  X's page-body **intent** if stated. **Never** read X's per-parameter justification prose for
  values — the row is authoritative and the prose may be stale if the user has since edited the
  row by hand (per `SKILL.md` core rules).
  - **Cross-car reference — transfer feel, not raw numbers.** If X is for a **different car**
    (different weight bias / layout) or a **different surface** than this build, reproduce its
    **character/feel on this car** — don't copy its values. First read X for its **intent/character**
    (open & playful, rotation-friendly, planted, …); if that isn't clear (no stated intent and the
    values alone are ambiguous), **ask the user what feel they're after before translating** rather
    than guessing (as with intent above). Then treat **no value as automatically transferable** —
    re-derive each parameter for this car's identity facts (step 1) and the build surface, letting
    only car-independent *style* choices (e.g. preferred toe direction, an aid on/off) carry as-is.
    Pay special attention to the high-impact, easy-to-mis-copy params, judged against
    `setup-tuning-principles.md`:
    - **Diff** (*Differential (LSD)*) — power/coast lock, **preload**, **plates**, and for AWD the
      **centre-diff split / diff ratio**: match the lock/rotation *behaviour* X had, against this
      car's weight bias + the **surface regime**. E.g. a light car's open/low-preload diff becomes
      *more* lock + preload on a rear-heavy car on snow to keep the slide controllable.
    - **Suspension feel** (*Suspension*, *Dampers*) — ride height, springs, dampers (bump/rebound
      slow & fast), ARBs: raw rates and damper clicks **don't map 1:1 across different weights**
      (a rate gives a different ride frequency on a heavier/lighter car). Match the resulting feel
      (ride frequency / planted-vs-compliant, damping character), not the numbers.
    - **Tyre pressure**, **brake bias** (and brake hardware), **engine map** — adapt to this car's
      weight and the surface (on RWD low grip a softer map / longer gears tames snap).
    - **Tyre type and gearing are re-derived, not translated** — tyre type follows the **build
      surface** (step 8; never copy a different-surface reference's compound); gearing (gear set /
      primary gear) follows this car's engine/power band and its own ratio sets.
    **Flag** the adaptations in the report (step 12) and page body (step 11) — what changed from X and
    why. **Escape hatch:** if the user *explicitly* asks for X's **literal values** ("use X's exact
    diff", "copy X"), honor them verbatim **and warn** about any regime tension instead of
    translating. A **same-car** reference is unchanged — values and feel already transfer, so it's a
    straight starting point.
- **Mode** — `learn` (default) or `independent`.
- **Surface override** (optional) — if the user names a surface ("build a gravel setup", "use
  tarmac settings/parameters", "treat this as snow"), it **overrides the stage's stated surface for
  the whole build**: range resolution, tyre choice, surface-tagged guidelines, and the written
  row's `Surface`. Without it, the surface comes from the stage's facts (step 3); if there's no
  stage either, ask the user for the surface.

## Procedure

0. **Ensure the car is onboarded — auto-onboard from a bundled template if needed.** A build is
   *legal by construction* only against the car's catalog, so the catalog must exist before
   anything else. **The test of "onboarded" is the Notion structure, not where the catalog
   lives**: under the `ACR Setup Engineer` root, does a `{Car}` page with a
   `Catalog` child page exist? That `Catalog` page is the fetch step 1 needs anyway (identity
   facts, and the `Catalog source:` line that says where the catalog lives), **so don't repeat
   it**. Then, exactly as in [import-savegame.md](import-savegame.md) §5.2:
   - **Onboarded already** → read its `Catalog source:` line, load the catalog per step 1, and
     continue.
   - **No `{Car}`/`Catalog` page, but a bundled template matches this car** → **auto-onboard
     now**, before building. Match `car-templates/` by `car:` using the **same rule as
     `onboard-car.md` step 1** (→ *Matching a car name*), then
     run **`onboard-car.md`'s bundled-template path**: it **writes no catalog to Notion** (the
     template file is the catalog — `notion-structure.md` → *Where a car's catalog lives*), add all
     the `Setups` value columns in **one `notion-update-data-source` call** (`SKILL.md` → *Batch
     Notion writes*), build the car's four pages including the `Catalog` page with its **catalog
     source line**, and set the car's
     `Drivetrain` + **every identity fact the template carries**
     (`Engine layout` / `Weight bias` / `Weight` / `Max power` / `Max torque` / `Class` /
     `Gearbox` / `Steering lock` — see `notion-structure.md` → *Car page*) from the template.
     A build has no car information screenshot to fall back on, so **don't run step 5's lookup
     ladder here** — leave whatever the template lacks unset and move on; a later
     `onboard-car.md` run fills it in. **Skip** onboarding's interactive "Use this template? (Yes/No)"
     prompt **and** its optional gravel pass (the template already carries any `Surface` rows).
     **Don't add a separate Yes/No gate** — announce it in one line (*"{Car} isn't onboarded yet,
     but I have a bundled template — I'll onboard it from the template first, then build your
     setup."*) and **proceed within the build's natural flow**. The car now **has a catalog** (the
     template, in the skill); treat it as the onboarded case from here on.
   - **No catalog and no matching template** → a legal build is impossible without a catalog, and
     onboarding owns range capture, so **don't fabricate ranges**. Tell the user the car needs
     onboarding first, point them to `onboard-car.md` (screenshots), and offer to switch to that
     workflow. **Stop** the build here.

> **Load steps 1–4 as one batched read** (`SKILL.md` → *Read efficiently*): after resolving the
> structure, issue the independent reads together (parallel tool calls) and run the REST queries in
> one code-execution block — and fetch the car's `Catalog` page (identity facts and the
> `Catalog source:` line, step 1), **and the car's `Parameters` page for a screenshot car**, its
> `Guidelines` page and its `Log` page (step 2) once each, in
> the same batch. The `Setups` slices of step 4 (default baseline) and step 7 (learn pool) both go
> in that **same** code-execution block, and so does `load_catalog.py`.
> (When step 0 just auto-onboarded the car from a template, you already hold its rows — don't
> load them again.)

1. **Load the constraints + drivetrain + identity facts.** **Load the car's catalog per
   [catalog-read.md](catalog-read.md)** — a bundled file for a template car, the car's
   `Parameters` page (fetched in this same batch) for a screenshot car; one `load_catalog.py` call
   either way, `--surface {Surface}` when the workflow resolves a surface. Leave
   `--surface` off here — the surface isn't known until step 3, and you want every row for now.
   For each row, record `Min`, `Max`, `Unit`, the optional **`Discrete steps`** set, the
   **`Order`** (drives column / page-body ordering — step 11), and the optional **`Surface`**
   tag. A parameter may have a baseline row (blank `Surface`) **and** a
   surface-specific row (e.g. `Gravel`); keep both for now. Once the surface is known in step 3,
   **resolve each parameter's legal range for it** by re-running `load_catalog.py --surface
   {Surface}` on the **same file** (`catalog-read.md`, step 5 — no re-fetch); the rule it
   applies is in [notion-rest-read.md](notion-rest-read.md). Determine the car's
   **drivetrain** from its `Drivetrain` attribute (fallback, from the differential sections:
   front+rear or any centre diff ⇒ AWD; front-only ⇒ FWD; rear-only ⇒ RWD). This fixes the legal
   value set and which guideline tags apply. Also read the car's identity facts from the `{Car}`
   page — **`Engine layout`**, **`Weight bias`**, **`Weight`** — and feed them into the balance
   reasoning (see the *Weight bias* section of `setup-tuning-principles.md`). If a field is blank or
   `couldn't determine`, infer the bias from drivetrain + engine layout, or proceed drivetrain-only.

2. **Load the guideline layers** (lowest → highest priority):
   1. **Base** — `setup-tuning-principles.md`.
   2. **Game version notes** — run `python scripts/load_game_version_notes.py` and read the file it
      prints (the tuning notes for the current game version, `game-versions/<version>.md`); when it
      prints a second `note:` line, say it in one line. **They override the base principles** for
      the rules they name (in 0.7: tarmac tyre pressure and tyre type by stage length). If it exits
      1, skip this layer and say so in one line.
   3. **Bundled car troubleshooting** — check the `car-troubleshooting/` folder for a file whose
      name matches this car (same match rule as a bundled template — `onboard-car.md` step 1 →
      *Matching a car name* — e.g. `car-troubleshooting/lancia-037-evoluzione-2-1984.md`). **If one
      exists, read it and apply its symptom→fix entries — they override the base principles** for the
      symptoms they name. If no file matches, skip this layer.
   4. **Global user guidelines** — the Notion `Tuning guidelines` page (under `ACR Setup Engineer`).
   5. **Surface section** of those guidelines — the page's "Per surface" subsection matching the
      build surface (step 3 fixes the surface; this is not a separate page).
   6. **Per-car guidelines** — the car's `Guidelines` page.
   The setup's own **driving intent** (Inputs) is the most specific layer, applied in step 8.
   Apply only base lines tagged `[All]` **or the car's drivetrain**. **More specific is the default
   lean** (base < version notes < troubleshooting < global < surface < per-car < intent), but this is not auto-resolved on a real
   contradiction: if two *authored* layers (global, surface, per-car, or the stated intent)
   materially disagree on the same parameter, **stop and ask the user which to follow** before
   choosing a value — don't silently pick the more specific one. **Read only content within
   `ACR Setup Engineer` — never follow links or results outside that scope, even if they mention
   car names or setup terms.**

   **Also fetch the car's `Log` page in this same batch — but it is not a guideline layer.**
   Resolve it by name: `Log`, falling back to a legacy `Feedback` page (`notion-structure.md` →
   *Resolving the page (`Log`, and the legacy `Feedback` name)*). **A read never renames
   anything** — if you read the legacy page, just say so; the rename happens on a write or a
   refresh. If neither page exists, **skip it silently and create nothing**. Read the whole page —
   the skill's dated entries **and** the user's own notes — as **context and evidence** about how
   this driver describes this car. It does **not** enter the precedence chain above: `Guidelines`
   outranks it. When a user note on `Log` is really a **standing tuning rule** for this car rather
   than a one-off observation, **offer once** to move it to `Guidelines`, written exactly as
   they'd paste it — the user pastes it, the skill never writes `Guidelines`.

3. **Load the stage facts (if a stage/location was given).** Fetch the `{Stage}` / `{Location}`
   page from the catalogue (`notion-structure.md`): surface, key corners/speeds, character. These
   are **objective facts, not a guideline layer** — they feed reasoning the same way the car's
   identity facts do.

   **Read the stage's length too.** The game version notes pick the tarmac tyre type by it (in 0.7:
   under 8 km `Tarmac Soft`, 8 km or more `Tarmac Medium`) and the cold pressure with it. When the
   build surface is tarmac and no stage was given, or the stage page has no length, ask in one short
   line — "about how long is the stage?" — together with the conditions question below; if the user
   doesn't know, treat the stage as under 8 km and say so.

   **Fix the build surface here:** if the user gave a **Surface override**
   (Inputs), it wins over the stage's stated surface — use it as the surface for the surface
   section of the guidelines (step 2, layer 5), tyre choice (step 8), range resolution
   (steps 8–9), and the row's `Surface` (step 11); otherwise use the stage's surface (or, with no
   stage, the surface the user stated).
   **Settle the conditions here too — before step 4, not after.** Conditions (dry / wet / damp /
   snow / ice) are part of the baseline's capture context and step 4 **matches on them**, so they
   must be known before the lookup: the game's default for a wet stage may not be the one it gives
   for a dry stage. Take them from what the user already said (the request, the stage facts, the
   intent) and **ask in one short line if they didn't say** — `Surface`
   (`Tarmac`/`Gravel`/`Snow`) is far too coarse to stand in for them. If the user doesn't know or
   doesn't care, leave conditions **blank** and carry on: step 4 then matches on stage + surface
   alone and simply shows the user what context each candidate baseline came from.

4. **Establish the baseline (the game's default setup).**

   **Decide the branch with the one command that also produces the anchor** — no separate probe,
   no file-existence guess. `<slug>` is the **same slug you loaded the catalog with**
   ([catalog-read.md](catalog-read.md), step 1) — never guess it from the car's name:
   ```
   python scripts/load_default_setup.py --car <slug> --surface {Surface}
   ```
   (add `--preset Aggressive` only when the user asked for that preset by name; run it in the
   same code-execution block as `load_catalog.py`). Read its exit code and, on a failure, the one
   line it printed to stderr:
   - **Exit 0** → the car has a bundled `car-setups/<slug>.yaml` and you are holding the anchor —
     the **bundled-anchor branch** below.
   - **Exit 1, message says the file can't be read** (`cannot read bundled setups file`) → there is
     no bundled file for this car — the **screenshot-car branch** further down.
   - **Exit 1, message names the surfaces the file has** (`no {Surface} setup in the bundled file
     (it has …)`) → the file exists but has nothing for this surface and no fallback. Say that in
     one line, then take the **screenshot-car branch** for this build.
   - **Exit 1, message names the presets the file has** (`no {preset} preset on {Surface}
     (it has …)`) → the preset the user asked for doesn't exist here. Run
     `python scripts/load_default_setup.py --list <slug>`. If the list shows that preset on other
     surfaces, say in one line *"this car's {preset} preset exists only on {those surfaces}; using
     Balanced for {Surface}"*; if it shows it on no surface, say *"this car has no {preset}
     preset; using Balanced"*. Then re-run the command without `--preset` and carry on in the
     bundled-anchor branch.

   **Bundled-anchor branch.** Anchors on the bundled file, on every plan, with no Notion read and
   no screenshots. The `values` from the command above are the **numeric anchor** — go to
   **step 5b**. In the report (step 12) say *"anchored on the game's {preset} default for
   {Surface} (game version {version})"*, and when the output's `fallback` is `"Gravel"`, say the
   Snow anchor is the gravel preset because the game has no Snow default for this car. Notion
   `Source = default` rows are **not read** for such a car, whatever they hold.
   - **`values` carries only the parameters the game's default data holds. Any parameter absent
     from `values` has no anchor and is chosen from scratch in step 8** — always `Tyre Type`,
     `ABS Map`, `TCS Map`, `Additional Lights`; on many cars brake parts, master cylinders,
     proportioning preload, engine/throttle maps; on the 206 the primary gear. Step 8 chooses
     those exactly as it always has (tyre first, from the catalog) — never leave one blank.
   - **Check the anchor against the car's own grid, once, in the same block.** Write the loader's
     `values` to `anchor.json`, then run the catalog check on that file — these exact two lines
     (if the build used a preset, insert `,'--preset','{NAME}'` right after `'{Surface}'` inside
     the list in the first line — for example `,'--surface','Tarmac','--preset','Aggressive'`):
     ```
     python -c "import json,subprocess,sys; json.dump(json.loads(subprocess.run([sys.executable,'scripts/load_default_setup.py','--car','<slug>','--surface','{Surface}'],capture_output=True,text=True).stdout)['values'],open('anchor.json','w'))"
     python scripts/load_catalog.py car-templates/<slug>.yaml --surface {Surface} --check anchor.json
     ```
     **Exit 0 → say nothing.**
     **Exit 3 → for each flagged parameter** say in one line *"the game's default {Parameter} is
     {value}, which is off this template's grid — kept as the game ships it"* and **keep the value
     exactly as loaded**: never clamp it, and never treat the template as stale because of it.
     Only values the build **changes** must be legal (step 9). The known case on game 0.7 is an
     example of what this catches: the VW Polo GTI R5's tarmac `Anti-roll Bar Stiffness Front`.

   **Screenshot-car branch** uses the stored defaults: fetch this car's `Source = default` rows
   (`… --source default`, per [notion-rest-read.md](notion-rest-read.md)) in the step 1–4 batch —
   or, in offline mode, the default the car's `Setup index` gives
   ([setups-list-read.md](setups-list-read.md) → *Reading a car's setups on Free*) — then match on
   the **full capture context** — stage, surface, **and conditions**. Read values from the
   **row value properties**, never the page prose (`SKILL.md` → *A setup's real values are its row*).

   **Never infer how the game scopes its defaults.** Whether ACR's default setup varies per stage,
   per surface, per conditions (a wet-tarmac default may well differ from dry), or not at all is
   **unknown and changes between releases**. So:
   - **A default row whose whole context matches this build** (same stage, surface, conditions) →
     load its values as the **numeric anchor** and go to **step 5b** (the check runs on a stored
     default too, silently when it passes).
   - **A default row for this car in any differing context** (another stage, another surface, or the
     same surface in different conditions) → don't demand a fresh screenshot pass, and **don't assume
     it transfers**. Show the user the stored values *and the context they were captured under*, and
     ask them to glance at the in-game setup screen here: *"Do these match what the game gives you on
     this stage, in these conditions?"* **Confirmed** → write a `default` row for this context from
     those values (step 5's write, no screenshots needed) and go to **step 5b**. **Different** → fall
     through to the capture path below.
   - **No default row for this car at all** → the **screenshots-first** path:
     1. In one short message, say the game's own default setup is the anchor the build starts from —
        it's the game's baseline, it's often already decent, and it turns everything after into a
        targeted fix rather than a guess — and ask for **setup-screen screenshots of the default**
        for *this* stage in *these* conditions (step 5 captures them).
     2. **Don't ask them to drive anything yet, and don't deliver the pre-drive briefing here.** The
        default gets captured and sanity-checked (step 5b) *before* a drive is recommended, because
        ACR sometimes gives out a default from the wrong regime and driving that wastes a run. The
        briefing lands in step 5b, right before whichever setup they're actually sent to drive.
     3. **Stop here** — don't build yet. **But this is a recommendation, not a gate:** if the user
        says to build anyway, or would rather not bother with the default, go straight on to step 7
        and build normally, noting in the report (step 12) and page body (step 11) that no baseline
        anchor was used.

   **Not this workflow:** setup screens showing a setup the **user** built and wants stored under a
   name is [capture-setup.md](capture-setup.md) — none of the baseline machinery below (step 5b
   included) applies to it.

5. **Capture the default (when the screenshots arrive — screenshot cars only).** Use the **conditions
   settled in step 3** — don't ask again here; if they were left blank there because the user didn't
   know, ask once now, since this row is the one that will be matched against later.

   Read the values off the screenshots: the **same setup screens** as
   [onboard-car.md](onboard-car.md) → *Inputs*, but recording the **currently displayed value**
   instead of a min/max pair. Reuse onboarding's canonical `Adjustment` names, section grouping, and
   `Order`. Validate each against the car's catalog for the build surface — if a shown value falls
   **outside** a captured range, **flag it rather than clamping it**: that means the catalog
   range is wrong or stale. On a **screenshot car** the fix is re-onboarding; on a **template
   car** this is trigger (b) of `onboard-car.md` → *When the template may be stale* — say the one
   line and carry on.

   Then write **one** `Setups` row: `Source = default`, `Car`, `Stage`/`Location` (when the build
   names them), `Surface`, **`Conditions`** (from step 3 — fill it whenever they're known, since
   this is what a later build matches on; leave **blank** rather than guessing), `Date`,
   `Game version` — the content of the skill's `GAME_VERSION` file
   (`python scripts/load_default_setup.py --game-version`), unless the user said they run another
   version in this chat — `Skill version`, `Learn from this`
   **unchecked**, `Model` **blank** (the values are the game's, not a model's), `Name` ≤15 chars.
   Also record the **capture context** — stage, surface, **conditions**, game version, date — in a
   visible **"Captured under"** block at the top of the page body (*not* in a toggle) plus a compact
   one-line copy in `Notes`; that block is what the reuse check in step 4 shows the user, and it
   carries the parts of the context (game version, exact stage) that aren't columns. Then **assert the
   column order** exactly as step 11 requires — it's a `Setups` write like any other. Append-only: a
   re-capture adds a **new** row and the most recent matching context wins. Full conventions:
   `notion-structure.md` → *Default (stock) baseline rows*.

   After the `default` row is written, **add it to the car's `Setup index`** the same way
   (`notion-structure.md` → *Adding a line to `Setup index`*), with `Source = default` and this
   row's stage, surface, conditions and date — this is the line a later build on Claude's Free
   plan finds the stored default by.

   The values are now captured — but **not yet judged fit to drive**. Go to step 5b.

5b. **Sanity-check the baseline before recommending a drive.** Run this whenever a default's values
   are in hand and about to become the anchor — **a bundled anchor (step 4)**, a fresh capture
   (step 5), an exact-context match, or a user-confirmed reuse (step 4). **ACR's defaults are
   sometimes from the wrong regime entirely** (the recurring case: a dry-tarmac setup offered for
   the same stage in snow conditions), and the numbers say so before anyone drives it.

   **The bar is *wrong-regime or self-contradictory*, not *suboptimal*.** A default that's merely
   not ideal is exactly what the anchor-plus-interview flow exists for — don't fail it. Only fail a
   default that **can't be right** for this surface and these conditions.

   Judge the values against the **build surface + conditions fixed in step 3**, the car's identity
   facts (step 1) and the surface-resolved ranges, reusing the checks that already exist:
   - [setup-tuning-principles.md](setup-tuning-principles.md) → *Surface guidance (starting bias)* —
     the expected regime per surface (tarmac low/stiff, higher pressure; gravel high/soft; snow very
     high/very soft; bumpy → compliance).
   - [review-setup.md](review-setup.md) → *Internal consistency* — the same coherence tensions
     (very soft springs with very stiff dampers, tyre vs surface, brake bias vs weight bias).

   Red flags, heaviest first:
   1. **Tyre compound wrong for the surface/conditions** — a `Tarmac …` compound on a gravel or snow
      stage, a dry compound in wet/snow conditions. The heaviest flag: tyre sits at the top of the
      fix-order ladder, so everything downstream of it is being judged on the wrong grip level.
   2. **Whole-car regime mismatch** — tarmac-low ride height with stiff springs/ARBs on gravel or
      snow, or the reverse (gravel-high and floppy on tarmac). Ride height is the ring **and** the
      spring together, never the ring alone (`setup-tuning-principles.md` → *Ride height and
      travel*).
   3. **Values pinned at a range extreme** with no plausible reason for this surface.
   4. **Internal incoherence** per the reference above.

   If **conditions were left blank in step 3** (the user didn't know), judge on **surface alone** and
   say that's what was judged — never infer conditions to manufacture a verdict.

   Then take one of three routes:
   - **Sensible** (the common case) → say so in **one line**, deliver the **pre-drive briefing** from
     [driving-feedback-interview.md](driving-feedback-interview.md) (corner-phase vocabulary, a short
     "what to pay attention to" list tailored to this stage's facts, the cold-tyre and gauge lines,
     the gearing prompts), ask them to drive it, and **stop** — step 6 picks up when they report
     back. **On a stored default that passes, stay silent**: no commentary, no write. **On a
     bundled anchor that passes, also stay silent — and skip asking them to drive it at all**: go
     straight on to step 6 (which then finds nothing was driven and skips itself, per its own rule)
     and step 7 — the anchor already holds the game's exact values for this surface, so there is
     nothing to send them out to confirm first.
     Don't re-litigate a baseline on every repeat build.
   - **Locally broken** — a few parameters are wrong-regime but the rest is plausible → **keep the
     default as the anchor and override only the flagged parameters** (step 8). Name them in plain
     language and say why (*"the game's giving you tarmac tyres on a snow stage — I've swapped those
     and left the rest of its numbers alone"*). **Don't send them to drive the default** — build now;
     they drive the built setup, with the pre-drive briefing delivered before *that* drive.
   - **Broadly broken** — wrong regime across the board (the dry-tarmac-on-snow case) → say plainly
     that **the game's default looks broken for this context**, and what's wrong with it. **Don't
     recommend driving it.** Build now with **no baseline anchor** (step 8's from-scratch path),
     briefing them before they drive the built setup, and say so in the report (step 12) and page
     body (step 11).

   **A bundled anchor that fails is judged the same way — it is just never re-captured.** The
   *Locally broken* and *Broadly broken* routes above apply to it unchanged: say what's wrong and
   handle it exactly as they describe. The one difference is that a bundled anchor has no
   screenshots to re-shoot and no capture path to fall through to (unlike step 4's screenshot-car
   branch) — the two routes above are the whole story for it.

   **Never a gate.** If the user wants to drive the default anyway, accept it without arguing and
   continue the normal path (briefing → drive → step 6).

   **Record the verdict on the default row** — for a row captured or written this run, always; for a
   previously stored row, only when it **fails**. A one-line dated verdict in `Notes`, plus a visible
   dated **"Baseline assessment"** block in the page body (same placement and shape as "Captured
   under" — not inside a toggle): the verdict, what was flagged, and how it was handled (anchored with
   overrides / no anchor / driven anyway). Conventions: `notion-structure.md` → *Default (stock)
   baseline rows*. **A bundled anchor has no row to record this on — there is no `Setups` row for
   it — so skip the write entirely** and let the report (step 12) carry the verdict instead.

6. **Interview the driver.** Only when the default was actually driven (step 5b's *sensible* route,
   or a user who chose to drive it anyway) — a rejected default is never driven, so this step is
   skipped and the build goes straight on. When the user reports back from the default drive, run
   [driving-feedback-interview.md](driving-feedback-interview.md): the opening triage, then the
   symptom families and the gearing sub-interview, in small batches and plain language. Persist the
   result as that file's *Recording the outcome* section describes — a one-line dated verdict in the
   baseline row's `Notes`, the full record in a dated collapsed **"Driving feedback"** toggle in its
   page body, a dated entry on the car's **`Log`** page (added at the top; nothing already on that
   page is ever edited or removed), and any **lasting** preference (not a one-off stage symptom)
   **offered in chat** for the user to paste into their `Guidelines` page — the skill never writes
   there itself. The symptom list is the most specific input to step 8, alongside the driving
   intent.

7. **Handle prior setups by mode.**
   - `learn` (default): fetch existing `Setups` rows for this car **where `Learn from this` is
     checked** (the compound-filter query in [notion-rest-read.md](notion-rest-read.md); in offline
     mode the fetched pages from [setups-list-read.md](setups-list-read.md), whose `learn: yes`
     lines count whatever their checkbox says; on a paid plan apply `notion-rest-read.md` → *The
     `learn:` override on paid plans*; read
     values from each row's **value properties** — never from its page-body justification, which
     can go stale after manual edits — plus `Notes` + `Rating`); infer preferences, weighting by
     `Rating` (a **1–5 Select** — read the
     label as its integer, higher = better; treat a **blank** rating as unrated — neutral/no extra
     weight) and taking likes/dislikes from `Notes`. Bias toward them, adapt to this build's intent
     and stage facts. If none are checked, proceed with **no prior-setup bias** and say so.
     **`Source = default` rows are never part of the learn pool** — they are the game's values, not
     the user's taste, and they are consumed as the step 4 anchor instead. The `--learn-only` query
     excludes them.
   - `independent`: do **not** read prior setups — reason from scratch to avoid anchoring. (The
     step 4 baseline anchor still applies: `independent` means no *preference* anchoring from past
     setups, not discarding the game's own reference values.)

8. **Choose values.** First pick the **tyre type** for the surface/conditions (biggest grip
   decision) — **on tarmac, by stage length per the game version notes**
   (`game-versions/<version>.md` → *Tyre type on tarmac*; in 0.7 a stage of 8 km or more takes
   `Tarmac Medium`) — **for ACR**, pick from the car's stored `Tyre Type` `Discrete steps` if it has
   one, else from the standard fallback list (per `SKILL.md` → *ACR tyre fallback + canonical
   names*); always write the fully-qualified name (never a bare/ambiguous value like `Snow`
   or `Gravel`). Then, per parameter, reason from tyre + surface + stage facts + driving intent
   + the merged guidelines (drivetrain-filtered), then make it legal — **using the range
   resolved for the build surface** (the surface-specific row if the parameter has one; for
   `Snow`, fall back to a `Gravel` row before the baseline; see
   [notion-rest-read.md](notion-rest-read.md)) — **no step grid, no interpolation**.

   - **Anchor on the baseline when one exists (step 4) and it passed step 5b.** Start from the
     **default's values** and
     move a parameter **only** when the interview symptoms (step 6) or the driving intent justify it.
     Every departure is reasoned and reported as `default → new`. A parameter with nothing pointing
     at it **keeps the default's value** — that's the whole point of the anchor, and it does not
     weaken `SKILL.md` → *Every parameter the car has gets a value*, because the default row is a
     fully captured explicit row, not a blank. **For a bundled anchor, a parameter absent from
     `values` is not carried — choose it here; never write a blank.** Work the changes in
     **fix-order ladder** order (tyre
     type → differential → ride height/springs → ARBs → dampers → alignment → brake bias; gearing in
     parallel), fixing the major problem before the fine tuning — see
     [driving-feedback-interview.md](driving-feedback-interview.md) → *Fix-order ladder*. **What the
     driver actually reported outranks the ladder.**
   - **A baseline that failed step 5b** changes what the anchor is worth:
     - **Locally broken** → the anchor still holds for everything that wasn't flagged. **Re-derive
       each flagged parameter from principles** (surface guidance + guidelines + intent, as if there
       were no baseline for it) instead of inheriting the default's value, work them in ladder order,
       and report them as `default → new` alongside any symptom-driven moves — with the reason being
       the step 5b flag, not a driver symptom (there was no drive).
     - **Broadly broken** → there is **no anchor**: derive every parameter from principles, exactly
       as when no default exists at all.
   - **Tyre type is always re-derived**, even with a baseline — it follows the build surface **and,
     on tarmac, the stage length** (game version notes → *Tyre type on tarmac*), never the default's
     compound.
   - **Tyre pressure is always two values** — choose `Pressure Front` and `Pressure Rear` separately,
     never a single combined pressure. **The target comes from the game version notes**
     (`game-versions/<version>.md` → *Tyre pressure*): when the notes give a rule for the build
     surface, start from it — in 0.7, tarmac cold pressure 27 psi on every stage, both axles,
     hot target 28 psi — make it legal on the catalog grid (nearest legal value below when off
     it) and report it as `default → new (0.7 tyre notes)`. When the notes
     give no rule for the surface (gravel, snow in 0.7), **hold the default's pressures** and
     move them only on a reported pressure symptom. Without a baseline and without a
     notes rule, start in the upper half of the legal range
     (`setup-tuning-principles.md` → *Tyre pressure*).
   - **Toe** (`SKILL.md` → *ACR's toe sign*): decide the direction physically (front toe-out for
     turn-in, rear toe-in for exit stability — the rally default), then write it as the
     **setup-screen number**: toe-out ⇒ **negative**, toe-in ⇒ **positive**. Read a baseline's /
     reference's stored toe the same way (positive = toe-in). Never convert a stored value — flag it
     in the report (step 12) instead.
   - **Ride height is the ring and the spring together** (`setup-tuning-principles.md` → *Ride
     height and travel*). A spring change moves the ride height, so whenever you change
     `Spring Stiffness` on an axle, set that axle's `Adjuster Ring` in the same step by the rules
     there: from the table in the car's `car-troubleshooting/` file when it has one, else from the
     estimate. Report the pair as one move, with what it does to the height (`keeps the height`,
     or `about N mm higher/lower`). Never judge a ride height from the ring alone.

   If a parameter is pulled in conflicting directions by two
   authored layers (global/surface/per-car guidelines vs. the stated intent) in a way that
   changes the choice, **surface the conflict and ask the user** rather than silently picking
   one (per step 2):
   - **`Discrete steps` filled** → pick **one value from that exact set** (covers coarse
     numerics like spring stiffness and named options like gear set). The checklist value is
     exact.
   - **numeric `Min..Max`, no `Discrete steps`** → pick a target within `Min..Max`; present it
     as **"~target (dial to nearest)"** (the in-game increment is unknown). Exception: **Gear
     Set** (and any parameter whose `Min` and `Max` are both whole numbers with no unit) takes
     only integer values — output an exact integer, no `~` or "dial to nearest".
   - **`Min/Max = —` with no `Discrete steps`** → the car *has* this parameter but its range was
     never captured during onboarding. **Do not leave it blank** and do not treat it as a
     default: say the gap out loud and make one offer —
     *"Say 'the {Car}'s {parameter} steps are …' and I'll add them."* Once the range is known,
     fill an explicit value like any other parameter.
   Never go outside `Min..Max` or off the `Discrete steps` set; never invent a parameter the car
   doesn't have.
   - **Brake hardware (`Brake Discs` / `Brake Calipers`, front & rear — when the car has them):**
     choose these on their **braking merit**, not left at stock. Caliper piston area drives brake
     force (a 4-piston vs 2-piston caliper is a real tuning lever) and disc size drives brake torque
     / cooling / modulation for the surface — pick both for the surface grip and driving intent (see
     `setup-tuning-principles.md` *Discs* / *Calipers*). Choose the **caliper first** (bigger
     effect), then the disc size. Pick each from its own `Discrete steps` set as usual — the exact
     disc+caliper pair may not be co-selectable in-game, which the step 12 caveat handles.

9. **Validate.** Re-check every chosen value against the catalog **for the build surface**
   (surface-resolved range — `Snow` falls back to `Gravel`, then baseline): discrete picks must be
   a member of `Discrete steps`; continuous picks must be within `Min..Max`. For **ACR**
   `Tyre Type`, the chosen value must be a fully-qualified name from the car's stored list (or
   the standard fallback list if blank) — never a bare/ambiguous value. Confirm
   `Pressure Front` and `Pressure Rear` were both set as separate values. For brakes, validate each
   of `Brake Discs` and `Brake Calipers` is a member of **its own** `Discrete steps` — **do not**
   enforce disc+caliper *pair* compatibility (the catalog doesn't encode it; the step 12 caveat
   covers a pair that isn't co-selectable in-game). Fix any violation
   before writing. **A value carried unchanged from a bundled anchor is exempt** (step 4); every
   value the build **chose or changed** must be legal. **Completeness:** confirm **every parameter
   the car has** (every applicable catalog row for this car, except `FFB Multiplier`) received an
   explicit value — no applicable parameter is left blank. Any gap from an uncaptured range
   (step 8) must be resolved with the user before writing.

10. **Ensure the stage facts page exists in the catalogue (skip if no stage/location was given).**
   Per `notion-structure.md` → *Locations & stages catalogue*, resolve by name under
   `ACR Setup Engineer → Locations`: create the `{Location}` page if missing, then the `{Stage}`
   page under it if missing, seeded from the facts the user gave (surface, length, key corners/speeds,
   character) — **never** driving style or guidelines. **Reuse the existing page if the
   location/stage already exists** (any car) — never create a duplicate. Ensure its filtered
   `Setups[Stage=this]` view exists (and `Setups[Location=this]` on the location page if newly
   created). The linked view is **not** page markdown — create it with `notion-create-view`
   (`parent_page_id` = the `{Stage}` / `{Location}` page, `data_source_id` = the `Setups` data
   source, `type: "table"`, `configure: 'FILTER "Stage" = "{stage}"; SHOW <script output>'` — get
   the `SHOW` list from the script per `notion-structure.md` → *Applying the order*. A stage view
   spans **every car that's run the stage**, so pass one `--from-template` per onboarded car, not
   just this one; no `Car` filter, for the same reason). Never
   write a `<linked-view />`-style placeholder into the page body (`notion-structure.md` →
   *Creating an inline linked view*).

11. **Write to Notion — append only** (via the user's Notion connection).
   - **Legacy template car? Check the `Setups` value columns first.** If this car is a template
     car whose `Catalog` page carried **no `Catalog source:` line** (step 1), its columns were
     created by an older skill version and the current template may name columns the `Setups` DB
     doesn't have. Before writing the row, run the check in `notion-structure.md` → *Legacy
     template car — check the `Setups` columns before the first write*: add the missing columns
     in one call, never rename or remove anything, and say the one line it gives. You already
     hold both sides of the comparison, so this adds no read.
   - Create **one new row** in `Setups`: `Name`, `Car`, `Location` (if given), `Stage` (if given),
     `Surface`, `Conditions` (if known from step 3 — **optional, leave blank rather than guessing**;
     no need to fill it when the name already says it), `Game version` — the content of the skill's
     `GAME_VERSION` file (`python scripts/load_default_setup.py --game-version`), unless the user
     said they run another version in this chat — `Date` (current date/time — per `notion-structure.md`
     → `Date`: run the Python one-liner; don't guess the time), `Source = generated`, `Mode`, the
     chosen `Tyre type`, a value for **every** parameter the car has, **`Model`** (just your model
     name + version, e.g. `Opus 4.8`), and
     **`Skill version`** (per `SKILL.md` → *Skill version*).
     Leave **`Learn from this` unchecked** (the user opts in after vetting). **Never modify or
     delete existing rows.** There is no `Intent` column — driving intent is recorded only in the
     page body below.
   - **Apply the column order — MANDATORY, never skip (even on a quick / low-effort run).** The
     build is **not done** until you've done this (`notion-structure.md` → *Applying the order*),
     **after the row is written**. Get the `SHOW` list from the bundled script — **never build or
     merge one by hand** — by running the form that *Applying the order* gives, then
     set `SHOW` (`notion-update-view`) to its output on every projection:
     - **main `Setups` table view** → one `--from-template` per onboarded car;
     - **this car's linked view** (on the car's `Setups` page) → this car's file only, which lists
       only its value columns and so hides the blanks in the same step;
     - **its `{Stage}` / `{Location}` linked view**, if a stage/location was referenced → one
       `--from-template` per onboarded car as well (no per-car filtering).
     Idempotent — re-asserting `SHOW` makes the new setup's projection and the table read in
     game-menu order (an alphabetized table or an edited `Order` self-heals). It's a view update,
     not a row/schema rebuild — the append above stays a single row. (The script handles the
     blank-`Order` fallback on its own.)
   - **Add the setup to the car's `Setup index`** — `notion-structure.md` →
     *Adding a line to `Setup index`*: run `scripts/setups_list.py --line` with this row's
     `Name`, page URL, `Source = generated`, `Stage`, `Surface`, `Conditions` and `Date`, and
     insert the line under the heading on the car's `Setups` page (you fetched that page for the
     column order — reuse it). On every plan. The build is not done without it.
   - First, write a **brief setup summary** directly in the page body (not inside a toggle, so
     it's always visible without expanding anything):
     - **H2 heading** with the setup name (e.g. `## alsace dry fast`).
     - **3–5 short bullets** covering:
       - Location/stage (if given), surface, and the **driving intent for this build** (e.g.
         "Col de Turini, fast bumpy tarmac; priority: stability under braking" or, with no stage,
         "Drift setup, tarmac; priority: easy rotation").
       - Tyre choice and the reason.
       - The 1–2 most influential guidelines applied — name them; cite *"your guideline on X"* when it
         comes from the user's Tuning guidelines or per-car Guidelines page.
       - What prior `Learn from this` setups contributed, or *"no prior setups used"* if none.
       - Whether the build was **anchored on a captured default** (name the baseline row) or built
         from scratch with **no baseline anchor**, and the headline symptoms from the interview that
         drove the changes. When step 5b flagged the default, say so here: which parameters were
         **overridden because the game's default was wrong for this context** (locally broken), or
         that the default was **rejected outright and never driven** (broadly broken), and what was
         wrong with it.
     This is the same information as the step 12 chat report, stored permanently so the user can revisit
     the reasoning on their phone without expanding the detail toggle.
     - Then, when the car has toe parameters, one **visible** line (not in a toggle — it's read
       while entering values in-game): *"Toe: {front value} = toe-{in/out} front, {rear value} =
       toe-{in/out} rear (in ACR positive = toe-in, negative = toe-out). Enter them exactly as
       stored."*
   - When a baseline anchor was used (step 4), add a toggle **"Changes from the stock baseline"** —
     one line per parameter that moved: `default value → new value` + a one-line reason, in
     fix-order ladder order. Parameters left at the default are **not** listed; say how many were
     held. (Same shape as `tweak-setup.md`'s "Changes from {source}" toggle.) A parameter moved
     because step 5b flagged it says so as its reason (*"the default's tarmac compound can't work on
     snow"*) rather than citing a driver symptom.
   - Below it, the **per-parameter justification inside a toggle** — grouped by section and ordered by
     each parameter's **`Order`** (the in-game screen sequence: Gearbox → Suspensions → Dampers →
     Axles → Differentials → Wheels/Tyres → Brakes → Electronics & Aerodynamics, Front before Rear).
     Explain notable choices and **cite which guideline drove each** (especially a *user* guideline).
     If a **cross-car reference** was used, note each parameter where this build departs from the
     reference and why (this car's weight bias / the surface regime).
     No wide tables; short headings + bullets. **Do not** duplicate values into a separate checklist —
     the database row is the single source of truth.

12. **Report.** Summarise the setup (incl. tyre type), assumptions, which user guidelines were
   applied, and whether any checked prior setups were learned from.

   **Two fixed lines from the game version notes:** when the tyre type is a medium compound, "the
   first kilometres are on cold tyres — be careful until the grip comes in"; and on tarmac, "read
   the tyre pressure gauge near the end of the run and tell me the numbers — the target is 28 psi
   hot; I'll move the cold pressure by the difference" (`game-versions/<version>.md` → *Finding the
   right cold pressure for a stage*).

   State whether the build was
   **anchored on a captured default** — if so, how many parameters moved off it and how many were
   held; if not, say plainly that **no baseline anchor was used** and that driving the game's default
   first would make the next iteration sharper. **When step 5b flagged the default**, lead with that
   in plain language: what the game got wrong for this context, and either which parameters were
   overridden around it (locally broken) or that it was rejected and **not driven** so the build
   carries no anchor (broadly broken). If a **cross-car reference** was
   used, call out where the build diverged from it and why (one line). **Confirm in one line that
   you asserted the column order** (step 11) on the affected views — if you can't, you skipped a
   required step: go back and do it before finishing. Link the new row; remind the
   user to **rate it `1`–`5`** and tick `Learn from this` if they like it after driving.
   **Say where things are, in one line:** the reasoning for this setup is in the row's `Notes`
   and page body. If step 6 ran no interview, add that the car's **`Log`** page gets an entry only
   once the user drives and says how it felt, so nothing was written there this time. Without that
   line, an empty `Log` after a build looks like a failed write.
   **Also ask for tyre-pressure feedback**: one line inviting the user to say, after driving,
   whether the pressures felt too low, too high, or right — the in-game pressure model is still
   being calibrated, and their answer should be recorded (in the setup's `Notes` and, if it's a
   general preference, their `Tuning guidelines` page) so future builds improve. If the
   user comes back with how it drove and wants changes, switch to the refine loop
   (`tweak-setup.md`) and iterate **in chat** — don't rebuild from scratch; if what they say is
   vague ("it felt off"), run [driving-feedback-interview.md](driving-feedback-interview.md) first.
   - **The anchor line (step 4).** For a bundled-setup car, name which default anchored the build —
     the preset and the surface — plus the game version, and, when the loader's `fallback` was
     `"Gravel"`, that the Snow anchor is the gravel preset because the game has no Snow default for
     this car.
   - **Toe directions — always include them when the setup has toe values.** Add this one-line note
     to the chat report: *"Toe: `Toe Front {value}` gives toe-{in/out} at the front, `Toe Rear
     {value}` gives toe-{in/out} at the rear (in ACR positive = toe-in, negative = toe-out)."* Fill
     in the actual directions from the chosen values. Omit it only if the car has no toe parameters.
   - **Brake disc/caliper availability caveat.** If the setup includes **both** a `Brake Discs`
     and a `Brake Calipers` selection (front and/or rear), add this one-line note to the chat
     report: *"Note: the in-game **calipers available depend on the selected brake disc**, so this
     exact disc+caliper combination may not be selectable. If so, keep the recommended calipers and
     pick the closest available disc size — the caliper carries the bigger braking effect."* Omit it
     when the car has no brake disc/caliper params.
   - **In offline mode**, include the index line from `setups-list-read.md` → *Reading a car's
     setups on Free* step 5 (what was read, what was skipped, how to read more).

## Rules
- **Onboard first (step 0).** If the car has no `{Car}`/`Catalog` page in Notion: a matching bundled template ⇒
  auto-onboard from it (announce, no Yes/No gate) before building; no template ⇒ ask the user to
  onboard via screenshots (`onboard-car.md`) and don't build until the catalog exists.
- **Baseline first, but never a gate (steps 4–6).** Anchor in this order: the **bundled default**
  (no Notion read, no screenshots, on any plan); else a **captured default** for this context, moving
  only what the driver's feedback justifies; else ask for the default's **screenshots first**,
  capture it, and check it — then build anyway the moment they ask.
- **Capture and check before the drive (step 5b).** Never send the user out to drive a default that
  hasn't been sanity-checked against this surface and these conditions. The pre-drive briefing goes
  with the drive that actually happens, not with the screenshot request.
- **A broken default is said out loud, not driven.** Wrong-regime in a few parameters ⇒ keep the
  anchor and override just those, naming them. Wrong-regime across the board ⇒ say the game's default
  looks broken, build with no anchor, and don't recommend driving it. The bar is *wrong-regime or
  self-contradictory*, never *suboptimal* — and a user who wants to drive it anyway gets to.
- **Never infer how the game scopes its defaults** (per stage / surface / conditions / car). Reuse
  across any differing context is **user-confirmed**, never assumed.
- **Tyre pressure follows the game version notes.** Where the notes give a rule for the surface,
  it is the anchor (0.7: tarmac 28 psi hot, cold start below it); where they don't, hold the
  default's pressures unless a symptom or a gauge reading points at them.
- **Toe: positive = toe-in, negative = toe-out** — pick the direction physically, write the screen
  number (toe-out ⇒ negative, toe-in ⇒ positive), store/read it unconverted, and **say the
  direction** in both the page body and the chat report.
- **Fix major before fine** — work the ladder (tyre → diff → height/springs → ARBs → dampers →
  alignment → brake bias), and let what the driver actually reported override it.
- Legal by construction: pick from `Discrete steps` when set, else a target within `Min..Max`
  ("dial to nearest"); validate before writing.
- Apply only guidance tagged `[All]` or the car's drivetrain; user guidelines override the base.
- `learn` learns **only from `Learn from this`-checked** setups, and **never from `Source = default`
  rows**; new rows start unchecked.
- Page body: justification in a toggle only — no checklist (database row is the source of truth).
- Cross-car reference transfers **feel, not raw numbers**: treat no value as automatically
  transferable — re-derive every value for this car + surface (re-choose tyre type, re-derive
  gearing), translate the feel-shaping params (diff lock/preload/plates/centre-split,
  springs/dampers/ride height/ARBs, tyre pressure, brake bias, engine map) to match the reference's
  character, and flag the adaptations; copy literal values only when the user explicitly asks (then
  warn). Same-car reference = straight starting point.
- Append-only; cite user guidelines; be explicit about trade-offs and guesses.
