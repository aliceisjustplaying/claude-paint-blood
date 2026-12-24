# Harnesses

Everything needed to run autonomous painters and critics against a Blood easel studio: **Pi**, **Antigravity (`agy`)**, **Claude Code**, **Capy / MCP**, and **single or multi-critic councils**.

## Layout

| Path | What it provides |
|---|---|
| `harness/painter/` | **Pi** painter extension (`painter.ts`), deterministic compaction (`compaction.ts`, `summary.ts`), easel tools (`easel-tools.ts`, `easel-client.ts`), image history & vision (`image-history.ts`, `vision.ts`, `pace.ts`), subscription quota waiting (`limits.ts`), direct inbox (`inbox.ts`, `inbox.py`), Stage-0 concept die roll (`concepts.ts`, `die_roll.py`), and **critics** (`critic.ts`, `visit.ts`, `visit-cli.ts`, `critic_system_prompt.md`). See [`harness/painter/README.md`](painter/README.md). |
| `harness/easel_mcp/` | **Easel MCP** server (`server.py` stdio, `http_server.py` Streamable HTTP) with sitting handoffs (`sittings.py`), critic visits (`critic.py`), Stage-0 concepts (`concepts.py`), and reference-library tools (`references.py`). Used by **agy**, **Claude Code**, and **Capy**. See [`harness/easel_mcp/README.md`](easel_mcp/README.md) and [`harness/easel_mcp/REMOTE.md`](easel_mcp/REMOTE.md). |
| `harness/agy/` | **Antigravity (`agy`)** custom agent (`painter.md`), launch/die-roll workflow (`LAUNCH.md`), and live transcript-to-viewer converter (`convert.py`, `watch.py`). See [`harness/agy/LAUNCH.md`](agy/LAUNCH.md). |
| `scripts/claude_easel` | **Claude Code** launcher on a local oil easel with sitting tools, `--concepts`/`--cut` die roll, `--resume`, and a dual-critic council (Pi + Claude Code). |
| `scripts/export_r16_studio` | Exports a self-contained painter studio (`bin/easel` built from Blood, `bin/studio`, `bin/box`, `notes/`, `notes/reference-library.json`). |
| `scripts/prepare_friedrich_studio` | Prepares a free-subject Friedrich studio and runner (for Pi or `--agy`), optionally with `--critic` and `--die-roll`. |
| `scripts/prepare_agy_studio`, `scripts/agy_die_roll` | Configures an exported studio for `agy` and runs Stage-0 die-roll handoff. |
| `scripts/prepare_capy_studio` | Exports a studio with its own MCP stdio server copy and prints its registration JSON. |
| `scripts/tell-painter` | Sends a direct message into a running Pi painter's inbox (`painter-inbox.json`). |
| `scripts/finish_painting`, `scripts/replay_clip` | Post-session finishing (from `live.ckpt` or replay) and hand-time timelapse rendering using Blood's `out/easel`. |
| `notes/round29/runner/` | House multi-sitting Pi runner (`r21_chains.py`), brief template, studio notes, and painting-effect counters. |

## Export a studio first

Every harness paints inside an exported studio folder (no source tree inside; `bin/studio` puts Blood's `easel` in painter mode):

```sh
scripts/export_r16_studio friedrich /path/to/paint-studio-abcdef
```

Available profiles: `friedrich`, `giverny`, `hopper`, `sargent`, `inness`, `alma-tadema`, `tonn`, `seurat`, `cezanne`, `impressionist`, `every`, `blank`. Set `STUDIO_WIDTH=4800` for a 4800 px studio, or `STUDIO_PGO=1` to build the exported easel with PGO. Set `BLOOD_THREADS` in the environment to control paint threads.

## Running each harness

### Pi (autonomous multi-sitting runner)

Prepare a studio and runner (add `--critic`, `--painter PROVIDER/MODEL:THINKING`, `--critic-model PROVIDER/MODEL:THINKING`, `--die-roll` as needed):

```sh
scripts/prepare_friedrich_studio /path/to/paint-studio-abcdef \
  --house notes/round29/runner \
  --runner-dir /path/to/runner \
  --studio-notes notes/round29/runner/studio_notes.md \
  --critic --die-roll

/path/to/runner/run.py --check   # inspect config without launching
/path/to/runner/run.py           # run sittings until finish_painting
```

Send a note to a running Pi painter at any time with `scripts/tell-painter /path/to/paint-studio-abcdef "Your message"`.

### Antigravity (`agy`)

Configure an exported studio for interactive `agy` (or pass `--agy --die-roll --sessions-root ~/.pi/agent/sessions` to `scripts/prepare_friedrich_studio`):

```sh
scripts/prepare_agy_studio /path/to/paint-studio-abcdef --sessions-root ~/.pi/agent/sessions
cd /path/to/paint-studio-abcdef
agy --agent easel-painter --model gemini-4-neon-high --effort high
```

See [`harness/agy/LAUNCH.md`](agy/LAUNCH.md) for the greeting/launch messages, Stage-0 `scripts/agy_die_roll`, and `watch.py`/`convert.py` viewer sync.

### Claude Code

Run Claude Code directly against an exported studio with `BRIEF.md`:

```sh
scripts/claude_easel /path/to/paint-studio-abcdef --run /path/to/run --concepts 10 --cut 4
scripts/claude_easel /path/to/paint-studio-abcdef --run /path/to/run
```

Continue an interrupted painting with `--resume "$(cat /path/to/run/sittings.session)"`. See [`harness/easel_mcp/README.md`](easel_mcp/README.md#claude-code-on-the-local-oil-easel).

### Critics and councils

Critics run as read-only sessions (`look` and `read` on `notes/journal.md`, `notes/to_critic.md`, and `out/easel/*.png` only; no paint tools, no studio code). They visit at the end of each sitting and when the painter calls `ask_critic` (up to 3 times per sitting), and open every report with `Verdict: finished` or `Verdict: not finished`.

Enable a single critic or a shuffled anonymous council of 2–26 critics via `PAINTER_CRITIC`:

```json
{
  "dir": "/path/to/run/critic",
  "args": ["--provider", "anthropic", "--model", "claude-opus-5-6", "--thinking", "xhigh"],
  "council": [
    { "label": "Opus 5.6", "args": ["-e", "/path/to/pi-black.ts", "--provider", "anthropic", "--model", "claude-opus-5-6", "--thinking", "xhigh"] },
    { "label": "Astra 6.3", "args": ["--provider", "openai-codex", "--model", "gpt-6.3-astra", "--thinking", "xhigh"] },
    { "label": "Fable 5.2", "args": ["-e", "/path/to/pi-black.ts", "--provider", "anthropic", "--model", "claude-fable-5-2", "--thinking", "xhigh"] }
  ]
}
```

A council member can also set `"host": "claude-code"` to run through the `claude` CLI (as `scripts/claude_easel` does). Both painters and critics wait out time-resetting subscription usage limits (5-hour/7-day Claude windows with ISO reset timestamps, OpenCode Go windows, and ChatGPT/Codex windows) instead of dropping critics or counting a quota hit as a crash.

To finish a painting, the painter must call `finish_painting` in a fresh sitting with no new painting marks after taking a whole-canvas look in normal color.

## Testing the harnesses

Build the Blood easel once (`scripts/build.sh`), then run:

```sh
EASEL_BIN="$PWD/out/easel" TMPDIR=/tmp node --test \
  harness/painter/test/concepts.test.ts \
  harness/painter/test/context-images.test.ts \
  harness/painter/test/critic.test.ts \
  harness/painter/test/easel-client.test.ts \
  harness/painter/test/easel-tools.test.ts \
  harness/painter/test/image-history.test.ts \
  harness/painter/test/inbox-hooks.test.ts \
  harness/painter/test/inbox.test.ts \
  harness/painter/test/journal.test.ts \
  harness/painter/test/limit-abort.test.ts \
  harness/painter/test/limits.test.ts \
  harness/painter/test/note-publication.test.ts \
  harness/painter/test/notebook.test.ts \
  harness/painter/test/pace.test.ts \
  harness/painter/test/recovery.test.ts \
  harness/painter/test/references.test.ts \
  harness/painter/test/summary.test.ts \
  harness/painter/test/vision-payload.test.ts \
  harness/painter/test/visit-lifecycle.test.ts

uv run --no-project python -m unittest \
  harness/painter/test/friedrich_models_test.py \
  harness/painter/test/test_die_roll.py \
  harness/painter/test/inbox_test.py

uv run --no-project --script harness/easel_mcp/test_protocol.py ProtocolTests PreparationTests
uv run --no-project --script harness/easel_mcp/test_critic.py CriticTests
uv run --no-project --script harness/easel_mcp/test_critic_prepare.py
uv run --no-project --script harness/easel_mcp/test_concepts.py
uv run --no-project --script harness/easel_mcp/test_agy.py
uv run --no-project --script harness/easel_mcp/test_remote.py
uv run --no-project --script harness/easel_mcp/test_references.py
(cd harness/agy && uv run --no-project python -m unittest test_convert.py test_watch.py)
```
