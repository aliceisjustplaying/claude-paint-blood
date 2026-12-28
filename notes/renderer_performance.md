# Blood renderer results

Empty buffers for wet paint accounted for a large part of peak memory.
Even after the layers at a pixel had mixed, that pixel could still own
room for a stack of films. Sampling every 251st wet pixel at the end of
chunk 9 of the 10,958-stroke painting suggested about 2,100 MiB of
reserved storage for just 11 MiB of live films.

A brush can reuse its buffers across bristle contacts. When the stroke
settles, the existing loop over the changed rectangle frees the empty
buffers. Live layers, pigment precision, sampling order and checkpoint
formats stay the same. A later stroke may have to allocate again.

## Combined results

Peak resident memory fell on all four runs. The 10,958-stroke gallery
replay and the live worker took longer. Every final PNG and all six saved
worker views matched the corresponding baseline, byte for byte.

| Original size | Strokes | Mode | Elapsed | Peak GiB |
|---|---:|---|---:|---:|
| 2400 × 1765 | 3,372 | Gallery | 8m 59s → 8m 44s (−2.7%) | 4.52 → 2.80 (−38.1%) |
| 2400 × 2308 | 10,958 | Gallery | 30m 02s → 31m 36s (+5.2%) | 6.32 → 3.92 (−38.0%) |
| 1920 × 2400 | 22,483 | Gallery | 12m 04s → 11m 11s (−7.3%) | 3.76 → 3.25 (−13.6%) |
| 1920 × 2400 | 22,483 | Live | 15m 23s → 16m 30s (+7.3%) | 4.10 → 3.41 (−16.8%) |

The baseline is `d52af5a`, including the worker memory guards. The combined
build is `c24c9f7`. The later merge of `fcbd84a` changes file error text.
The release checks on `b6932ed` include that merge and single-thread
coverage for a scheduling test. CPU time rose by 0.1%, 5.5%, 2.1% and 7.3%
in table order. These results support a memory improvement. They do not
establish a reliable speedup.

The gallery clock includes startup, every logged chunk and writing the
lit PNG. Live time sums the 65 paint requests, including preparing rollback.
Live peak includes saving, a rejected brush request, a corrective edit,
rest, reopening the session and resuming it. The six saved views must agree
throughout. Live and gallery lighting differ.

Each comparison used the same 4-vCPU, 16 GiB Linux VM for both builds, one
render at a time. The 10,958-stroke control ran earlier on its VM. The
other pairs ran consecutively. Each build ran once per row. Wall time is
sensitive to host load. In earlier screening the same executable took 745
and 907 seconds on one machine with identical input.

## What helped and what did not

- Keeping buffers for one more stroke used 4,346 MiB and took 2,059 s
  on the 10,958-stroke painting. Immediate release alone used 3,952 MiB
  and took 1,842 s. Growing stacks one layer at a time raised peak memory
  on both paintings tested.
- A single destination call in `plough_straight_slices` reduced the
  disassembled routine from 2,519 to 1,211 instructions. In isolation it
  took 1,650 s on the 10,958-stroke replay, versus 1,802 s on the original.
  It made little difference on 3,372 strokes. The combined results above
  include the cost of releasing buffers.
- In the live profile, a development build spent 186 CPU seconds rebuilding
  brush contact versus 23 in the original. Drying now invalidates blocks
  only where a height change reaches the filter. A brush refreshes just
  the blocks in its footprint and paints from the same sampled path.
- The original live worker wrote 71.78 GiB of rollback data. Preparing
  it took 131 of 1,235 s in a separate profile. Retaining rollback lets
  a painter keep working after a refused edit.
- The stored pigment plane can use pages for isolated marks. Full passes
  still need contiguous pixels. Forms and their shadows use the area their
  solids can cover. Layers sharing a mask share its depth data.
- Doubling the space between bristle contacts failed 71 more cases. Moving
  the start of a rolling filter sum changed a knife mark by up to 145
  channel levels out of 255. Both changes were dropped. A compact film
  representation also lost paint across a worker handoff.

## Reproducing the checks

Use Blood 0.0.22 and `scripts/build.sh` for both revisions. The private
paintings and output images stay outside the repository. Use a fresh
directory for each replay and a log that specifies the original size.

```sh
run=$(mktemp -d)
BLOOD_THREADS=4 EASEL_ROOT="$run" XDG_CACHE_HOME="$run" \
  "$bin" run "$log" --gallery --out "$run/gallery.png"
```

Record elapsed and CPU seconds, process high-water RSS and hashes of the
input, executable, PNG and standard output. Alternate order when repeating
trials. Keep training and instrumented builds out of the results.

Run `blood test --all-reaching` and `tools/verify --easel "$bin"`.
The same 240 of 241 verifier cases passed on the starting branch, main and
the candidate. Breakwater reports 60% tacky in Blood and the Rust text
fixture expects 61%. Blood wrote identical PNG, checkpoint and text bytes
before and after. No expectation was changed.

The 120 paired replays on engines 9 and 10 matched main on image bytes,
text and timing-independent state digests. Eleven cases exercised native
canvas saves and shared checkpoints with both readers and writers. All
176 opens across the two baseline comparisons passed. Live studio
checkpoints still require their matching build.
