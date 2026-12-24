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

`lua` may use nothing of the system, and `paint` and `keep` only threads. `easel/os.blood` holds the only calls of libc:
for answering a client within a deadline and for counting a file's names, which Blood's `std.sys` doesn't do.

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
- A session is two processes: a server, and a worker that paints. If the worker crashes, that chunk is lost and the
  painting comes back from its log.
