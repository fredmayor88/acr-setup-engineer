# Workflow: ask a question / explain a setup or tuning concept

Answer the user's **questions** about car setups and tuning — grounded in the bundled knowledge
base (`setup-tuning-principles.md`), the user's own Notion data when a specific setup is in scope,
and model knowledge, with a disclosed web-search fallback. This workflow is **read-only**: it
**never writes to Notion**. It explains and teaches; it does not build, tweak, or critique.

Examples it handles:
- *"What's the impact of a stiffer vs softer ARB?"* (conceptual)
- *"What are the basic rules for setting up ARBs and diffs?"* (conceptual)
- *"Why does my `alsace dry fast` setup have the ride height set like that?"* (setup-specific)
- *"Why is the front ARB stiffer in `alsace dry fast` than in `wales wet grip`?"* (comparison)

Read `setup-tuning-principles.md` (the reasoning base) before answering. Read
`notion-structure.md` and `notion-rest-read.md` only when the question is **setup-specific** and
you need to load data.

## Inputs
- **The question** — free-form. May be conceptual, or about a named setup, or a comparison of
  two setups.
- **Optional anchors** — a setup name (e.g. `alsace dry fast`), a car, a location/stage, a surface, a
  drivetrain. Use them to scope and to apply the right drivetrain filter.

## 1. Classify the question
Decide what to load **before** answering:

- **Conceptual** ("what does X do?", "basic rules for ARBs/diffs?", "why would I run more
  preload?", "which of these two values is more locked — 45/45 or 30/30?") → no Notion needed. Go
  to §2.
- **Setup-specific** ("why is X set like that in setup S?") → load the one setup from Notion. Go
  to §3.
- **Comparison** ("why is X stiffer in setup A than setup B?", "what's different between A and
  B?") → load both setups from Notion. Go to §3, then §4.

If a question mixes shapes (e.g. "what does ARB stiffness do, and why is mine so soft?"), answer
the conceptual part from the base first, then load the setup for the specific part.

## 2. Conceptual path (no Notion)
Answer from `setup-tuning-principles.md`, and for anything the current game version changes (tyre
pressure target, which compound lasts a stage) from the game version notes —
`python scripts/load_game_version_notes.py` and read the file it prints:

- **"What does parameter X do / what's the impact of more vs less?"** → explain the physics effect
  from the relevant *Parameters* subsection (e.g. *Axles — anti-roll bars* for ARBs, *Differential
  (LSD)* for diffs). When the user asks specifically what a setting *does in the game*, quote or
  paraphrase the authoritative ACR text in **`parameter-reference-template.md`** (the verbatim
  in-game parameter definitions, also the seed for the user's Notion `Parameter reference` page).
- **Factual claims about ACR game mechanics — verify, don't recall.** Any question that resolves
  to a concrete fact about what a setting does or which direction it pushes (e.g. "which is more
  locked, a 45/45 or 30/30 LSD ramp?", "does a higher master-cylinder value brake harder or
  softer?", "is positive toe toe-in or toe-out?") must be answered by **checking the relevant line
  in `setup-tuning-principles.md` (reasoning base) or the verbatim in-game text in
  `parameter-reference-template.md`**, not from memory — these
  conventions vary between games and are easy to invert. Example: for the LSD ramp question, the
  base states **"Lower ramp angle = more lock"** — so a **30/30** ramp is more locked than a
  **45/45** one; answer by citing that line, not by asserting it unsourced. **Toe is the
  standing trap**: in ACR **positive = toe-in, negative = toe-out** (this skill once said the
  opposite; that was wrong). Answer any toe-direction question from that line
  (`parameter-reference-template.md` → *Toe*, `SKILL.md` → *ACR's toe sign*), and say the direction in
  words whenever you explain or quote a toe value. **Ride height is the second trap**: the
  adjuster ring raises the car but adds no travel, a softer spring lowers the car, and a toe value
  is a length, not an angle. Answer questions on the ring, ride height, travel, bump stops, and
  what the camber and toe numbers mean from `setup-tuning-principles.md` → *Ride height and
  travel* and *Wheels — alignment* (and the car's `car-troubleshooting/` file when it has
  suspension numbers), not from general knowledge of real cars.
- **"Basic rules for X?"** → give the heuristics: the *Balance cheat-sheet (which way to push)*,
  the *General rule* ("stiffer where you want less grip/more response; softer where you want more
  grip/compliance"), and the *Workflow / methodology* ordering (tyre first → survival before
  balance → start soft → change a few things at a time → diff + brake bias give the most change).
- **Drivetrain filter** — apply it **only if the question names a car or drivetrain**. Otherwise
  explain the universal `[All]` effect and then note where FWD/RWD/AWD diverge (e.g. a locked
  front diff means understeer on FWD; a locked rear means power-oversteer on RWD **on grip**, but
  steadies a loose/wandering rear at/over the limit on low grip — the direction flips with grip
  regime, see *Differential (LSD)* in `setup-tuning-principles.md`). Don't hide the
  drivetrain-specific nuance just because no car was named.
- **User guidelines** — if the question is about *how to tune* and the user has a global
  `Tuning guidelines` page that speaks to it, fold that in and flag that their own preference
  overrides the base (later wins: base → global guidelines → surface section ("Per surface" on
  that same page) → per-car → the setup's own driving intent, most specific). Only read it if
  it's readily reachable within `ACR Setup Engineer`; don't go hunting.

Keep answers concrete and physical. Cite which lever pushes which way (front vs rear, power vs
coast ramp, slow vs fast damper) rather than vague "it depends".

## 3. Setup-specific path (load from Notion)
Load data the same way `review-setup.md` does (steps 1–4) — **but to explain, not to critique**,
and with two exceptions: **skip the `Log` read**, and **don't ask for a missing stage** (use the
stage only when the setup names one).

### 3a. Identify the setup(s)
Navigate to `ACR Setup Engineer → Setups` and find the row(s) matching the given name(s). Stay
within `ACR Setup Engineer` scope — never issue workspace-wide Notion searches; discard any result from
outside `ACR Setup Engineer`.

**In offline mode** (`egress: none` this chat — `notion-rest-read.md` → *Offline mode*) look the
name up in the car's `Setup index` first: [setups-list-read.md](setups-list-read.md) →
*Finding one setup by name* (`scripts/setups_list.py --find`), then `notion-fetch` the matched
page — its properties are the row. If the name isn't in the index, don't search the
database — say the setup isn't in the {Car}'s index and offer to add it: *"Paste its Notion
link here and I'll add it to the index and use it"* (`setups-list-read.md` → *Adding a setup
by link*). The lookup above is for `egress: ok` only.

- **Unique match:** load all value properties plus `Car`, `Location`, `Stage`, `Surface`,
  `Conditions` (may be blank), `Mode`,
  `Notes`, `Rating`.
- **Multiple matches:** list them (Name / Car / Stage / Date) and ask the user to pick.
- **No match:** tell the user and stop.
- If the row has **no parameter values filled** (e.g. a metadata-only import), say so — there's
  nothing to explain — and stop.

### 3b. Load constraints + drivetrain
**Load the car's catalog per [catalog-read.md](catalog-read.md)** — a bundled file for a template
car, the car's `Parameters` page (fetched in this same batch) for a screenshot car; one
`load_catalog.py` call either way, `--surface {Surface}` when the workflow resolves a surface.
Here it is the setup's `Surface` (step 3a), so pass it. Read `Drivetrain`
(FWD/RWD/AWD) from the car's `Catalog` page. **Resolve each parameter's legal
range for the setup's `Surface`** — the surface-specific row if one exists; for `Snow`, fall back
to a `Gravel` row before the baseline (see `notion-rest-read.md`).

### 3c. Load the guideline layers
Same precedence chain as `build-setup.md` / `review-setup.md` (lowest → highest):
1. **Base** — `setup-tuning-principles.md`.
2. **Game version notes** — run `python scripts/load_game_version_notes.py` and read the file it
   prints (the tuning notes for the current game version, `game-versions/<version>.md`); when it
   prints a second `note:` line, say it in one line. **They override the base principles** for the
   rules they name (in 0.7: tarmac tyre pressure and tyre type by stage length). If it exits 1,
   skip this layer and say so in one line.
3. **Bundled car troubleshooting** — check the `car-troubleshooting/` folder for a file whose name
   matches this car (same match rule as a bundled template — `onboard-car.md` step 1 →
   *Matching a car name* — e.g. `car-troubleshooting/lancia-037-evoluzione-2-1984.md`). **If one exists, read
   it and apply its symptom→fix entries — they override the base principles** for the symptoms they
   name. If no file matches, skip this layer.
4. **Global user guidelines** — `Tuning guidelines` page under `ACR Setup Engineer`.
5. **Surface section** — that page's "Per surface" subsection matching the setup's `Surface`.
6. **Per-car guidelines** — the car's `Guidelines` page. **Fetch it** — it is its own page under
   `{Car}`, not part of `Catalog`, so reading the identity facts does *not* give you this layer.
   Batch that fetch with the other reads (`SKILL.md` → *Read efficiently*).
The setup's own **driving intent** (its page-body summary) is the most specific layer. Apply only
lines tagged `[All]` **or the car's drivetrain**.

### 3d. Load stage facts (if the setup references one)
Fetch the `{Stage}` / `{Location}` page from the catalogue (`notion-structure.md`): surface,
length, key corners/speeds, character. These are **objective facts** — what the driver was aiming
for comes from the setup's own page-body summary, not the stage page.

### 3e. Explain the value
For each parameter the user asked about (or, if they asked "explain this setup" broadly, the
handful that matter most given the stage/intent):
- State **what the parameter does** (from the principles / in-game text).
- Place the chosen value **in its surface-resolved range** — is it soft/stiff/low/high, near an
  end or mid-range? If `Discrete steps` are filled, say which step it is.
- Give the **reason it's there**: cite the layer that drives it — a base principle, a user
  guideline, the surface bias, the stage facts, or the setup's stated intent. When a user
  guideline or the setup's stated intent is the reason, **say so explicitly** ("because your
  guidelines say you like a planted rear", "because this setup's intent was a fast and bumpy
  tarmac stage").

This is an **explanation, not a review** — don't hunt for problems. Only raise a concern if the
user explicitly asks "is this right / good?", or if a value is a **hard constraint violation**
(outside `Min..Max` / not in `Discrete steps`), which you should mention plainly since it means
the value won't behave as intended.

## 4. Comparison path (two setups)
Load both setups (§3a–3d for each). Then:
- **Diff** the parameter(s) the user asked about (or surface the biggest handling-relevant
  differences if they asked "what's different?"). Present differences in `Order` sequence.
- For each difference, explain the **handling consequence** of the direction, grounded in the
  principles — e.g. *"front ARB is stiffer in A (X) than B (Y) → more front lateral load transfer
  → A trades front grip for less roll and a more understeer-stable, responsive front; B keeps more
  front compliance/grip."*
- Tie it back to **why** each setup went that way: each setup's `Surface`, stage facts, and
  stated intent (a tarmac/fast intent wants stiffer/lower; a bumpy/rotation intent wants
  softer/higher). If the setups are for different surfaces, lead with that — it explains most
  differences.
- If both values resolve to **different legal ranges** (different surfaces), note that the same
  raw number can mean different things; compare position-in-range, not just the absolute value.

## Web search policy
Answer from the **bundled base + model knowledge first**. Use web search **only** when the
question needs information the base doesn't cover — current/community meta, a recent ACR build
change, a car or feature not in the knowledge base — and **tell the user** when an answer leaned
on the web. Prefer the curated base over single-creator opinions when they conflict; the base was
already filtered for physical soundness.

Carry the **game-version caveat** for build-dependent topics — tyre compound behaviour, the tyre
heating/pressure model, and bump/rebound transition behaviour change between game versions. What
the current version does is in the game version notes (`python scripts/load_game_version_notes.py`);
where the notes are silent, flag that web advice is a strong starting point to verify in-game, not
a guarantee, and say which game version it was written for when the source says.

## Rules
- **Read-only — never write to Notion.** This workflow only reads; it produces a chat answer. (If
  the user wants the explanation saved to the setup's page, that's the `review-setup` workflow.)
- **Stay within `ACR Setup Engineer` scope** — same name-resolution and scope discipline as every
  workflow; never issue workspace-wide searches; discard any out-of-scope result before it
  influences the answer.
- **Drivetrain-aware** — apply only guideline/principle lines tagged `[All]` or the car's
  drivetrain when a car is in scope.
- **Layered — the user wins.** When a user guideline or the setup's stated intent drives the
  answer, cite it; their preference overrides the base.
- **Grounded and concrete** — explain in terms of real levers and effects; never invent a
  parameter the car doesn't have, and don't fabricate a reason for a value the data doesn't
  support (if you can't tell why, say it's within range and plausibly a taste choice).
