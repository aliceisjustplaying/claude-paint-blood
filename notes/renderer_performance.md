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

## Where the development build slowed down

On the 22,483-stroke session, a worker profile estimated 23 CPU seconds
rebuilding brush contact in the starting build and 186 in the development
snapshot. The latter also incurred 117 million minor page faults, up from
60 million. A minor fault can occur when the worker touches a freshly
allocated page. It does not imply a disk read. Time spent preparing
rollback was nearly unchanged.

One source of extra work was a large drying rectangle. It can span old
strokes and still contain very few pixels where paint actually rises.
Commit `8332d78` checks those pixels before marking a contact block stale.
It includes the border that can affect the filter and keeps pending
changes from earlier marks.

The following probes use the isolated change on `fe35ff6`. Each group
compared the same 65 chunks on one VM. All final pictures matched, as did
the intermediate worker saves after recovery and restart.

| Workload | Build | Wall seconds | CPU seconds | Peak MiB |
|---|---|---:|---:|---:|
| Gallery | Starting point | 735 | 1,132 | 3,862 |
| Gallery | Development snapshot | 699 | 1,269 | 3,611 |
| Gallery | Precise contact update | 663 | 1,129 | 3,717 |
| Live | Starting point | 903 | 1,612 | 4,233 |
| Live | Development snapshot | 1,016 | 1,927 | 3,941 |
| Live | Precise contact update | 981 | 1,785 | 3,889 |

The live change recovered only part of the slowdown. Further trials
separate worker allocation policy, repeated drying work and the brush
loops themselves.

## Ideas set aside

- Keeping empty stacks for one more stroke took 2,059 seconds and
  4,346 MiB for the 10,958-stroke gallery replay. Immediate release
  took 1,842 seconds and 3,952 MiB on the same machine.
- Combining four destination calls reduced the disassembled size of
  `plough_straight_slices` from 2,519 to 1,211 instructions. The
  3,372-stroke painting changed from 907 to 894 seconds in one run group
  and from 508 to 512 in another. The code size reduction alone gives
  no clear evidence of a speedup.
- Keeping the bottom layer of a new pair outside its film vector made
  some public film operations lose paint. A targeted test also caught
  this when the pair was handed to a worker. That representation is
  excluded.
- Doubling the spacing between bristle contacts failed 71 additional
  verification cases. It did not qualify for a timed run.

## Correctness checks

Run the Blood tests and `tools/verify`. Preserve the original report when
comparing. In this series the Breakwater study prints 60% tacky where the
fixture expects 61%. Its image matches. Small fixtures are useful for
correctness only.

Extra checks cover serial and parallel drying, rag contact with paged
paint, clear medium after a reload, rays entering a cropped shadow,
invalid brush coordinates inside Lua `pcall`, and memory checks when no
hand time is due. A final image by itself cannot catch all of these.
