# claude-paint in Blood

Engines 9 and 10 of [claude-paint](https://github.com/aliceisjustplaying/claude-paint), ported from Rust to
[Blood](https://github.com/anomalyco/blood) 0.0.19: the paint engine, a Lua 5.5 interpreter and the `easel` program, with
no C library of its own and no unsafe code. The reference is the Rust easel at `54d53468`.

New paintings are engine 10's, which mixes paint by smoother and newly measured data; a log that says `--@ engine 9` is
painted as before.

- `paint`: the engine: canvas, wet and dry paint, pigments, brushes, knives, pencils, pastel, rag, cracks, masks, forms.
- `lua`: the interpreter that painters' scripts run in, translated from Lua 5.5.1.
- `easel`: the program: Lua commands, sessions, logs, saves, looks, frames, replay and finishing.
- `atelier`: the zero-Python Blood CLI for studio preparation, reference libraries, die rolls, multi-sitting runners, inbox delivery, stdio MCP server, Agy transcript conversion, replay pacing, and verification.
- `keep`: writes any state to bytes and reads it back.
- `vendor/image`: Blood's own PNG and JPEG package.
- `harness`: painter and critic harnesses for Pi (`harness/painter`), Antigravity (`harness/agy`), and MCP / Claude Code / Capy assets (`harness/easel_mcp`).
- `scripts`: Blood builds (`scripts/build.sh`, `scripts/build_atelier.sh`), studio export (`scripts/export_r16_studio`), and zero-Python shims over `out/atelier`.
- `notes`: easel guide, techniques, materials research, reference library manifest, and historical runner notes (`notes/round29/runner`).

`lua` has no system capabilities. The renderer uses threads, a clock and resident memory readings.
`easel/os.blood` contains the calls to libc for client deadlines, file link counts and Linux worker limits.

## Harnesses

The repo carries the full painter and critic harness stack so studios built from this Blood easel can run under **Pi**,
**Antigravity (`agy`)**, **Claude Code**, or **Capy / MCP** without a separate checkout:

- **Export a studio:** `scripts/export_r16_studio <profile> /path/to/paint-studio-<hex>` builds Blood's `easel` from
  committed source and packages `bin/easel`, `bin/studio`, `bin/box`, and stripped `notes/` (via `atelier`).
- **Pi:** `harness/painter/` (`painter.ts`, `compaction.ts`, `limits.ts`, `inbox.ts`) with Blood's `atelier prepare-studio`,
  `atelier stage0`, and `atelier run` (also accessible via `scripts/prepare_friedrich_studio` and `scripts/tell-painter`).
- **Antigravity (`agy`):** `harness/agy/` (`painter.md`, `LAUNCH.md`) with `atelier prepare-agy`, `atelier die-roll`,
  `atelier agy-convert`, and `atelier agy-watch` (via `scripts/prepare_agy_studio` and `scripts/agy_die_roll`).
- **Claude Code:** `scripts/claude_easel` (`atelier claude-easel`) over Blood's `atelier mcp` with Stage-0 concept die roll,
  sitting handoffs, resumption, and a dual-critic council (Pi + Claude Code).
- **Critics & councils:** `harness/painter/critic.ts`, `visit.ts`, and `visit-cli.ts` support single critics and
  shuffled anonymous councils (2–26 critics across Pi and Claude Code), waiting out subscription usage limits until
  their reset window rather than dropping critics from a visit.

See [`harness/README.md`](harness/README.md) for quick-start commands and tests, plus
[`harness/painter/README.md`](harness/painter/README.md), [`harness/agy/LAUNCH.md`](harness/agy/LAUNCH.md), and
[`harness/easel_mcp/README.md`](harness/easel_mcp/README.md).

## Build and run

    scripts/build.sh               # out/easel, in about a minute
    scripts/build.sh --pgo         # the same with a profile of what runs while it paints; slower to build
    scripts/build_atelier.sh       # out/atelier (or: scripts/build.sh --atelier)

    easel open painting            # start a session, or go on with one
    easel do 'canvas{size=300, aspect=1.25, linen=14, ground={{pile={{"lead white", 1}}, um=100, apply="knife"}}}'
    easel look
    easel close
    easel run paintings/lua/painting.lua --out p.png

`easel help` lists the rest. `EASEL_ROOT` is the studio folder; without it, the checkout you are in. `BLOOD_THREADS` sets
how many threads it paints with; the picture doesn't depend on it.

## Worker memory

A live session budgets the main painting, scratch, Lua, undo and native painting objects together. When an
operation exceeds its allowance, the easel rejects the whole chunk, including earlier strokes and assignments in it.
The painter can retry with a smaller operation. A Lua `pcall` cannot turn a resource refusal into a partial commit.
The easel can also use fewer threads for a pass or a callback when the copies would take too much room.

On Linux the default worker budget is 75% of the smaller of machine RAM and the detected cgroup limit.
Set `EASEL_MEMORY_MIB` before opening a studio to lower it, in whole MiB, at least 64. For example, on a dedicated
16 GiB VM, `EASEL_MEMORY_MIB=9216 easel open painting` budgets 9 GiB. If several sessions share a machine,
divide the available memory among them. This is a per-worker budget. Leave room for the supervisor and other programs.

- Normal work targets at most three quarters of that budget in resident memory to leave room for rollback and saving.
  The worker also accounts for writable mappings on Linux and lowers its Linux data limit (`RLIMIT_DATA`), respecting
  smaller inherited limits. This is a last line of defense. File mappings and other processes can still use memory.
  The first canvas also needs room for thread stacks. On a tight budget, try lowering `BLOOD_THREADS`.
- Systems without detected RAM use an 8 GiB default. Outside Linux only the application checks apply.
  Offline `run` opts into the worker budget when `EASEL_MEMORY_MIB` is set. A replay `check` uses spare memory
  and can be interrupted when the painter needs the canvas again.
- The worker may release an inactive scratch session and reopen it from its log. It can also skip an optional
  replay checkpoint under pressure. Closing still saves the live painting. Reopening may take longer in either case.
- A chunk has 1 MiB for printed output and feedback. A `globals` listing has its own 1 MiB limit. Painting names
  and string options are limited to 4096 bytes. Recursive canvas, recipe, outline and selection inputs have a 1 MiB
  expansion allowance and a nesting limit of 32. A wipe pass or smudge can use up to 50 million samples. Shorter paths,
  wider hatch spacing and smaller masks can help when planning an outline or a drawing would exceed the budget.
- The supervisor accepts at most 16 waiting requests. A request and the waiting queue each have a byte limit of
  one thirty-second of the worker budget, up to 64 MiB. A command header can use 64 KiB.

## Saves

`run --checkpoint-out p.ckpt` (or `.ckpt.zst`, `.ckpt.gz`) and `--dump-state DIR` write the canvas as the Rust easel does,
`PAINTC19` to `PAINTC22`, and `finish` and `render-checkpoint` open such saves from either program. What a closed session
leaves in `live.ckpt`, and `--native-save-out`, is this easel's own format: smaller, and only for this easel.

## Checking

    tools/verify                   # about 15 seconds
    blood test --all-reaching      # about 10 seconds

`tools/verify` paints 246 small scenes, switches, probes and studies, the scenes by both engines, and compares them with
what stock Rust painted (`tests/rust`): the text must be the same and the pictures must look the same. It also checks that
1, 4 and 8 threads paint the same to the bit, and opens saves that Rust wrote. With `--rust EASEL` it has Rust open this
easel's saves too, and `--full` adds 13 widths and the two studies at full size (a few minutes).

## What differs from Rust

- Only engines 9 and 10. Older logs, the watercolor experiment and the optional state store are not here.
- Maths functions are its own, not macOS's library, and may differ in the last place. Pictures differ a little for it, and
  `--state-digest` lines are only comparable with this easel's own.
- The server keeps the studio open if the painting worker dies. It rebuilds from the committed log and a compatible
  checkpoint when available. If a failure happens while saving a reply, check whether the chunk was recorded before
  retrying it. Use the same easel build when reopening a session with a checkpoint.
