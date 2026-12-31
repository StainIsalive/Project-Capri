# Capri 2.5 architecture

```
                 ┌─────────────────────────────┐
   hotkey/tray/  │  Capri process (floating)   │
   wake-name ───▶│  orb UI (Tk) + animation    │
   typing/voice  │  presence · personality     │
                 │  memory · permissions/tools │
                 │  screen gate · voice        │
                 │  IPC server 127.0.0.1+token │
                 └──────┬───────────────┬──────┘
        seam 2: plugin  │               │ seam 3: --exec allowlist
                 ┌──────▼───────────────▼──────┐
                 │  DeepWare (terminal)        │
                 │  companion verb (plugin)    │
                 └──────────────┬──────────────┘
        seam 1: shared brain    │ deepware.toml [bot]
                 ┌──────────────▼──────────────┐
                 │  Ollama (local, open model) │
                 └─────────────────────────────┘
        cloud (off by default): generic OpenAI-compatible client,
        key from env var named in config, policy off|ask|decide.
```

Why separate: a terminal cannot float above windows, own a tray
icon, or register a global hotkey. Capri is her own process;
DeepWare stays the terminal. Same character, two homes.

## Module map (`capri/`)

| Module | Job |
|---|---|
| `config` | TOML, safe defaults, validation, save |
| `personality` | teasing greetings (brief §2 verbatim), system prompt, brief replies |
| `state` | presence machine hidden/summoned/thinking/speaking/napping/offline + nap timer |
| `animation` | rig states, trigger map, easing, orb poses, drag physics, sprite player |
| `brain` | Mock/Ollama/Cloud brains + local-vs-cloud router |
| `deepware` | discovery (seam 1) + allowlisted bridge (seam 3) |
| `memory` | learned-from-interactions JSON store; no view/edit UI |
| `permissions`/`tools` | once/forever/deny grants; executor refuses without grant; real tools |
| `screen` | absolute gate + Windows GDI capture + foreground app |
| `voice` | SAPI out, whisper.cpp+ffmpeg in (push-to-talk), gated wake-name loop |
| `win32` | ctypes: cursor, foreground, work area, SendInput |
| `tray_hotkey` | Shell_NotifyIcon + RegisterHotKey via ctypes |
| `ui_orb` | always-on-top orb rendering the animation engine |
| `calls` | meeting-link parser, permission-gated join, role config |
| `discord_calls` + `discord-sidecar/` | Discord own-tile call presence: stdlib controller (barge-in, trust, permission gate) + isolated Node sidecar (discord.js/@discordjs/voice, DAVE) |
| `ipc` | localhost token HTTP (seam 2 server side) |
| `onboarding` | setup (skip/resume) + doctor with exact fixes |
| `production` | logging, single-instance lock, autostart |
| `app` | wires it all; `__main__` is the CLI |

## IPC protocol

`POST /status|/summon|/hide|/say` on `127.0.0.1:<random port>`,
header `X-Agent-Token` must match `~/.capri/runtime.json`
(`{port, pid, token}`, written on start, removed on clean exit).
`/say` body `{"text": ..., "confirm_cloud": true|false|null}`;
a cloud-confirmation question returns `needs_confirmation: true`
instead of silently escalating. Brain down = HTTP 503 with the
honest reason. Wrong token = 403.

## Trigger map (working assumption, brief §9 open item)

summoned→excited, thinking→thinking, speaking→idle,
task_done→done, good_result→excited, error→sad, napping/offline→
asleep, edge-sit→sitting, walking→walking, user_input→idle.
Transient states (excited/done/sad) hold 2.5s then settle to idle.
Each state has distinct orb motion + colour/label; Smart's frames
replace the orb per state with no code change.

## Conflicts (decisions, not bugs)

| Conflict | Current ruling in code |
|---|---|
| Wake-by-name (brief §3) vs DeepWare push-to-talk/no background listening | Off by default; opt-in with warning in setup. Push-to-talk is the compatible path. Pain decides (PAIN-ACTIONS). |
| Cloud reasoning (brief §5) vs DeepWare open-models-only | Client is generic + blank + off. Hosted *open-model* endpoints listed in GETTING-IT; pointing at a closed host is Pain/colleague's call. |
| Hidden memory (brief §7) vs transparency | No view/edit UI shipped. Export/delete-all undecided — HANDOFF. Store is plain JSON so a future ruling is honourable. |
| Verb name: `capri` would shadow DeepWare's bot-name ask-alias (`capri "..."` talks to the bot; plugin verbs join taken-words and deactivate the alias) | Verb is `companion`. Evidence: DeepWare `core/session.py` taken_words/bot_ask_aliases, `core/botname.py` collision rules. |
| Brief says "Smart"; user is Pain | Brief left as-is; docs use Pain, character-design credit stays Smart per brief. |

## Security notes

- IPC binds 127.0.0.1 only, random port, 256-bit token,
  constant-time compare. `runtime.json` holds the token: it lives
  in the user's own data dir (same trust as DeepWare config);
  other local users on a shared PC could read it — acceptable for
  a personal machine, noted honestly.
- DeepWare bridge: argv list, no shell, metacharacters rejected,
  read-only allowlist.
- Tools: every action needs a once/forever grant; deny revokes.
  `permissions.json` is the audit trail of standing grants.
- Screen: gate off = capture adapter never called (tested).
  Captures are bytes in memory, never persisted by default.
- Cloud key: env-var name in config only; value read at call time,
  never logged/stored. Logs contain no secrets, memory, screen
  content or conversation text.
- Plugin permissions declared (`network`+`filesystem` for localhost
  IPC + runtime.json); DeepWare permissions are a declaration, not
  a sandbox — only enable code Pain wrote/read.
