# Harnesses

Everything needed to run autonomous painters and critics against a Blood easel studio: **Pi**, **Antigravity (`agy`)**, **Claude Code**, **Capy / MCP**, and **single or multi-critic councils**.

## Layout

| Path | What it provides |
|---|---|
| `atelier/` | **Zero-Python Blood CLI (`out/atelier`)** built via `scripts/build_atelier.sh`: studio preparation (`prepare-studio`, `check-studio`, `prepare-agy`, `prepare-capy`), source stripping & reference library (`strip-sources`, `build-reference-library`), Stage-0 die roll (`die-roll`, `stage0`), Pi multi-sitting runner (`run`), Claude Code launcher (`claude-easel`), inbox (`inbox`, `tell-painter`), stdio MCP server (`mcp`), Agy transcript tools (`agy-convert`, `agy-watch`), dynamic replay pacing (`replay-pace`), launchd/MCP registration (`launchd-plist`, `mcp-registration`), and verification (`verify`). |
| `harness/painter/` | **Pi** painter extension (`painter.ts`), deterministic compaction (`compaction.ts`, `summary.ts`), easel tools (`easel-tools.ts`, `easel-client.ts`), image history & vision (`image-history.ts`, `vision.ts`, `pace.ts`), subscription quota waiting (`limits.ts`), direct inbox (`inbox.ts`, backed by `out/atelier inbox`), Stage-0 concept tool (`concepts.ts`), and **critics** (`critic.ts`, `visit.ts`, `visit-cli.ts`, `critic_system_prompt.md`). See [`harness/painter/README.md`](painter/README.md). |
| `harness/easel_mcp/` | **Easel MCP** schemas, prompt texts, and docs (`tools.json`, `sitting-tools.json`, `critic-tools.json`, `*-message*.txt`, `README.md`, `REMOTE.md`), served by Blood's `atelier mcp`. |
| `harness/agy/` | **Antigravity (`agy`)** custom agent (`painter.md`) and launch/die-roll workflow (`LAUNCH.md`), paired with `atelier agy-convert` and `atelier agy-watch`. See [`harness/agy/LAUNCH.md`](agy/LAUNCH.md). |
| `scripts/build_atelier.sh` | Builds Blood's `out/atelier` CLI (`scripts/build.sh --atelier` also builds it). |
| `scripts/claude_easel` | Zero-Python shim over `atelier claude-easel` for **Claude Code** on a local oil easel with sitting tools, `--concepts`/`--cut` die roll, `--resume`, and a dual-critic council (Pi + Claude Code). |
| `scripts/export_r16_studio` | Exports a self-contained painter studio (`bin/easel` built from Blood, `bin/studio`, `bin/box`, stripped `notes/`, `notes/reference-library.json`). |
| `scripts/prepare_friedrich_studio` | Zero-Python shim over `atelier prepare-studio` to prepare a studio and `run-config.json`, optionally with `--critic` and `--die-roll`. |
| `scripts/prepare_agy_studio`, `scripts/agy_die_roll` | Zero-Python shims over `atelier prepare-agy` and `atelier die-roll`. |
| `scripts/prepare_capy_studio` | Zero-Python shim over `atelier prepare-capy` to export a studio and print its `atelier mcp` stdio registration JSON. |
| `scripts/tell-painter` | Zero-Python shim over `atelier tell-painter` to queue a direct message in `painter-inbox.json`. |
| `scripts/finish_painting`, `scripts/replay_clip`, `scripts/replay_pace` | Post-session finishing and hand-time timelapse rendering using Blood's `out/easel` and `out/atelier replay-pace`. |
| `notes/round29/runner/` | Historical Round 29 runner notes, `brief_template.md`, and `studio_notes.md`. |

## Export a studio first

Every harness paints inside an exported studio folder (no source tree inside; `bin/studio` puts Blood's `easel` in painter mode):

```sh
scripts/export_r16_studio friedrich /path/to/paint-studio-abcdef
```

Available profiles: `friedrich`, `giverny`, `hopper`, `sargent`, `inness`, `alma-tadema`, `tonn`, `seurat`, `cezanne`, `impressionist`, `every`, `blank`. Set `STUDIO_WIDTH=4800` for a 4800 px studio, or `STUDIO_PGO=1` to build the exported easel with PGO. Set `BLOOD_THREADS` in the environment to control paint threads.

## Running each harness

### Pi (autonomous multi-sitting runner)

Build `out/atelier` (`scripts/build_atelier.sh`), then prepare and run a studio (add `--critic`, `--painter PROVIDER/MODEL:THINKING`, `--critic-model PROVIDER/MODEL:THINKING`, `--council ...`, `--die-roll` as needed):

```sh
out/atelier prepare-studio /path/to/paint-studio-abcdef \
  --run-dir /path/to/run \
  --studio-notes notes/round29/runner/studio_notes.md \
  --critic --die-roll

out/atelier check-studio /path/to/run/run-config.json
out/atelier run /path/to/run/run-config.json --check   # inspect config & assembled Sitting-1 message
out/atelier run /path/to/run/run-config.json           # run sittings until finish_painting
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

Build Blood's `easel` and `atelier` (`scripts/build.sh && scripts/build_atelier.sh`), then run:

```sh
blood check
blood test --all-reaching

EASEL_BIN="$PWD/out/easel" ATELIER_BIN="$PWD/out/atelier" TMPDIR=/tmp node --test \
  harness/painter/test/*.test.ts
```
