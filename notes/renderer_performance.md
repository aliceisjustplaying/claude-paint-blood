# Measuring the Blood renderer

The question is how long a painter waits and how much memory a worker needs
through a whole painting. Use real, stroke-heavy logs at their recorded size.
The logs and their images stay outside the repository.

## Protocol

Build each revision with the same Blood compiler and `scripts/build.sh`.
Use a fresh process and empty session and cache directories for each gallery
run. The test workers have four vCPUs and 16 GiB on Linux. Only one render
runs per worker at a time. Keep all recorded strokes and all chunks. For a
log that records its own size, the gallery command is

```sh
BLOOD_THREADS=4 EASEL_ROOT="$run" XDG_CACHE_HOME="$run" \
  "$bin" run "$log" --gallery --out "$run/gallery.png"
```

Record elapsed seconds, user plus system CPU seconds and process peak
resident memory (MiB). Compare the input, executable, PNG and standard
output hashes. Alternate run order on the same machine and report paired
results for the finalists. Keep profile builds and compiler training runs
out of those results. A single run can screen an idea. Even an unchanged
executable took 745 and 907 seconds on successive batches on one host.

For a live session, send each logged chunk to one worker. Sum the time of
the paint requests, including preparing rollback. Separately measure the
peak across the entire session, including saving, rejected work, recovery
and restart. Check that the worker can reject an excessive brush, discard
the failed chunk's Lua assignments, accept a valid edit, rest, reopen and
resume. Compare the saved views through each step. Live and gallery views
use different lighting.

## Early experiments

The starting point is `d52af5a`, including the worker memory guards.
Isolated variations use `fe35ff6` as a common development snapshot.
Results below are single runs of each variant. Several are deliberately
rejected experiments. They do not measure the current branch head.

| Painting | Experiment | Time in seconds | Peak MiB |
|---|---|---:|---:|
| 3,372 strokes, 61 chunks, 2400 × 1765 | Starting point | 792 | 4,616 |
| | Development snapshot | 745 | 4,351 |
| | Grow film buffers one slot at a time | 837 | 4,602 |
| | Free empty film buffers after every stroke | 891 | 2,787 |
| 10,958 strokes, 58 chunks, 2400 × 2308 | Starting point | 1,802 | 6,471 |
| | Development snapshot | 1,960 | 6,542 |
| | Grow film buffers one slot at a time | 1,936 | 7,045 |
| | Free empty film buffers after every stroke | 1,842 | 3,952 |
| 22,483 strokes, 65 chunks, 1920 × 2400, live | Starting point | 1,242 | 4,219 |
| | Development snapshot | 1,511 | 3,987 |
| | Free empty film buffers after every stroke | 1,495 | 3,481 |
| | Return idle heap pages at the wet paint sweep | 1,420 | 3,658 |

The final PNGs matched the starting point in each group. An instrumented
replay sampled every 251st wet pixel at chunk boundaries. At chunk 9 of
the 10,958-stroke painting, the sample implies about 2,100 MiB of reserved
film storage with only 11 MiB of live films. Empty buffers are expensive.
Freeing them at every stroke also forces later strokes to allocate again.
Growing one slot at a time increased peak usage on both gallery paintings.

The starting worker wrote 71.78 GiB of rollback snapshots across 65 chunks
in a separate profile. Preparing them took 131 of 1,235 seconds. A change to
snapshot writing alone cannot deliver a large overall speedup.

## Correctness checks

Run the Blood tests and `tools/verify`. Preserve the original report when
comparing. In this series the Breakwater study prints 60% tacky where the
fixture expects 61%. Its image matches. Small fixtures are useful for
correctness only.

Extra checks cover serial and parallel drying, rag contact with paged
paint, clear medium after a reload, rays entering a cropped shadow,
invalid brush coordinates inside Lua `pcall`, and memory checks when no
hand time is due. A final image by itself cannot catch all of these.
