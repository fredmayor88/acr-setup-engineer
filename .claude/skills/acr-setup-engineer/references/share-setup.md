# Workflow: share a setup as a plain-text snippet

Generate a compact, copy-pasteable plain-text summary of a setup so the user can share
it via Discord, WhatsApp, a forum, or any other channel. **Read-only** — this workflow
never writes to Notion.

## Inputs
- **Car** and **game** (default ACR)
- **Setup name** — if not specified, fetch the car's existing setups from Notion and ask
  the user to pick one

## Procedure

1. **Locate the setup.** Fetch the car's `Setups` DB rows (filtered to that car, per
   `notion-rest-read.md`). Find the row matching the requested setup name.
   **In offline mode** (`egress: none` this chat — `notion-rest-read.md` → *Offline mode*) look
   the name up in the car's `Setup index` first: [setups-list-read.md](setups-list-read.md) →
   *Finding one setup by name* (`scripts/setups_list.py --find`), then `notion-fetch` the
   matched page — its properties are the row. If the name isn't in the index, don't search the
   database — say the setup isn't in the {Car}'s index and offer to add it: *"Paste its Notion
   link here and I'll add it to the index and use it"* (`setups-list-read.md` → *Adding a
   setup by link*). The lookup above is for `egress: ok` only.
   If not found on a paid plan (`egress: ok`), list the available setups and ask the user to pick; do not proceed until one
   is identified.
   **Fetch the car's `Catalog` page — and the car's `Parameters` page for a screenshot car — in
   the same batch** (`SKILL.md` → *Read efficiently*): step 2
   needs its `Catalog source:` line to know where the catalog comes from. Nothing else on that
   page is used here — this workflow reads no identity facts and no guidelines.

2. **Load section + unit metadata.** **Load the car's catalog per
   [catalog-read.md](catalog-read.md)** — a bundled file for a template car, the car's
   `Parameters` page (fetched in this same batch) for a screenshot car; one `load_catalog.py`
   call either way, `--surface {Surface}` when the workflow resolves a surface (it doesn't here,
   so leave it off). Take `Section`,
   `Adjustment`, `Unit`, and `Order` for every parameter. This is the only way to know which
   section each value belongs to, what unit label to append, and the display order.

3. **Build the snippet.** Group parameters by `Section` and order them — both the sections and
   the parameters within them — by each parameter's **`Order`** (`notion-structure.md` → *Setups
   column order*): the in-game screen sequence (Gearbox → Suspensions → Dampers → Axles →
   Differentials → Wheels/Tyres → Brakes → Electronics & Aerodynamics, Front before Rear).
   One line per parameter:

   ```
   Adjustment: value unit
   ```

   - Skip any parameter whose value is blank or absent in this setup row — don't show
     empty lines.
   - Omit a section entirely if it has no non-blank values.
   - Append the `Unit` label after the value with a space (e.g. `0.057 m`, `-1.5 °`,
     `57500 N/m`). If `Unit` is blank, omit it.

4. **Output the snippet** inside a fenced code block so it is easy to select and copy.
   Lead with a header line: `{Car} · {Setup name}`, or `{Car} · {Stage} · {Setup name}` when the
   setup's `Stage` property is not blank, then a blank line, then the grouped values. After the
   last section, if the setup's `Model` property is not blank, append a blank line
   followed by `Built with: {Model}`. Omit the line entirely for imported setups (where
   `Model` is blank).

   **Toe sign note — include it whenever the snippet contains a toe value.** After the last
   section (before any `Built with:` line), append a blank line and:

   ```
   Note: in ACR positive toe = toe-IN, negative = toe-OUT. Enter these values exactly as shown.
   ```

   It travels with the snippet because whoever pastes it into the game needs it (`SKILL.md` →
   *ACR's toe sign*). Toe values are shared **as stored** — never converted.

### Example output

```
Lancia Stratos HF · alsace dry fast

[Gearbox]
Gear set: 2

[Suspensions]
Adjuster Ring Front: 0.057 m
Spring Stiffness Front: 57500 N/m
Adjuster Ring Rear: 0.065 m
Spring Stiffness Rear: 42500 N/m
ARB front: 3
ARB rear: 2
Camber front: -1.5 °
Camber rear: -1.0 °
Toe Front: -0.0005 m
Toe Rear: 0.0005 m

[Brakes]
Brake balance: 58 %

[Electronics]
ABS: 3
TCS: 2

Note: in ACR positive toe = toe-IN, negative = toe-OUT. Enter these values exactly as shown.

Built with: Sonnet 4.6/normal
```

(In this example the front toe `-0.0005` is toe-**out** and the rear `0.0005` is toe-**in** — the
usual rally alignment. The example shows the format; a real snippet has exactly the settings and
units of the car's catalog. ACR has no ride-height setting: the `Adjuster Ring` and
`Spring Stiffness` set it together, and toe is a length in metres, not degrees.)

## Rules
- Never write to or modify Notion — this workflow is strictly read-only.
- **Toe: positive = toe-in, negative = toe-out** — share values as stored and carry the toe note
  inside the snippet whenever it contains a toe value.
- No justifications in the snippet; those live in the Notion page toggles.
- Scope reads to `ACR Setup Engineer` only — do not search the workspace broadly.
