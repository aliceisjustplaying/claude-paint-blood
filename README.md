# claude-paint in Blood

Engines 9 and 10 of [claude-paint](https://github.com/aliceisjustplaying/claude-paint), ported from Rust to
[Blood](https://github.com/anomalyco/blood) 0.0.19: the paint engine, a Lua 5.5 interpreter and the `easel` program, with
no C library of its own and no unsafe code. The reference is the Rust easel at `54d53468`.

New paintings are engine 10's, which mixes paint by smoother and newly measured data; a log that says `--@ engine 9` is
painted as before.

- `paint`: the engine: canvas, wet and dry paint, pigments, brushes, knives, pencils, pastel, rag, cracks, masks, forms.
- `lua`: the interpreter that painters' scripts run in, translated from Lua 5.5.1.
- `easel`: the program: Lua commands, sessions, logs, saves, looks, frames, replay and finishing.
- `keep`: writes any state to bytes and reads it back.
- `vendor/image`: Blood's own PNG and JPEG package.

`lua` may use nothing of the system, and `paint` and `keep` only threads. `easel/os.blood` holds the only calls of libc:
for answering a client within a deadline and for counting a file's names, which Blood's `std.sys` doesn't do.

## Build and run

    scripts/build.sh               # out/easel, in about a minute
    scripts/build.sh --pgo         # the same with a profile of what runs while it paints; slower to build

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
