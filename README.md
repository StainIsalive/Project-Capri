# Capri 2.5

Capri 2.5 is Pain's full floating desktop companion app: witty, a
little dominating, very techie, hidden until summoned, animated
from Pain's sent design. She sits on a floating desk in her hero
idle, keeps her original colours, and offers message, microphone
and settings controls from the floating window.

She is a separate process bridged to DeepWare because a terminal
cannot float, sit in the tray, or hear a global hotkey. The core
is Python 3.11+ and Windows ARM friendly; optional voice/Discord
components are detected and installed only with explicit consent.

## Install / update

Extract `capri-2.5.zip`, open the extracted `capri` folder, then:

```text
python -m capri setup
python -m capri doctor
python -m capri run --show
```

On Windows, `Capri.bat` also launches her. Updating triggers fresh
Capri 2.5 onboarding (setup version 3) while preserving existing
choices as defaults. Setup scans the computer first, explains
every coded choice and recommendation, supports skip/quit/resume,
and finishes with live brain, voice and summon checks.

## Everyday controls

- Summon: `Ctrl+Alt+C` by default
- Talk: `Ctrl+Alt+T` by default; press once and speak. She answers
  when you stop, or lets you check the words first (your choice in
  setup). Talking needs one free 482MB download, offered by
  `python -m capri setup senses`; it then works offline and your
  voice stays on the PC
- Hide: `Ctrl+Alt+H` by default
- Floating icons: message, microphone, settings, hide
- Settings: nearly every config field, grouped naturally with
  plain help, defaults and recommendations

Everyday keys such as Ctrl+C are never silently stolen. Dangerous
hotkeys migrate to safer combos unless explicitly kept.

## Brain, voice and privacy

- Local DeepWare/Ollama brain first.
- Cloud `ask` is recommended for hard tasks; automatic switching
  is free-only. Paid models require explicit provider/model/key.
- Best free voice by default: Kokoro via sherpa-onnx when
  installed, otherwise labelled Windows SAPI fallback. Paid voice
  is accessible only by explicit choice.
- Screen watching off means blind even when summoned.
- Wake-by-name off means no background listening.
- Secrets live only in environment variables; config and settings
  hold variable names, never secret values.
- Computer work is permission-gated once/forever/ask/deny.
- Learned memory has no view/edit UI by design.

## Colour

Capri herself always keeps her original Glitter Riot colours.
Custom colour applies only to the text box and UI chrome:
Glitter Riot, Imperial, Toxic Ice, or custom hex.

```text
python -m capri colors
python -m capri colors preset 2
python -m capri colors set primary #ff145e
python -m capri colors reset
```

## DeepWare and Discord

Capri discovers DeepWare config, reuses its local brain route, and
ships a companion plugin for summon/hide/say/status. The DeepWare
command-panel/plugin takeover is sequenced after the current bug
and animation gates; the old DeepWare bot is preserved, not deleted.

Discord own-tile call presence is included with announcement,
addressed replies and interruption handling. It remains optional
and requires Pain's bot/token/Node sidecar setup.

## Honest proof boundary

Linux tests prove logic, onboarding, settings, packaging and frame
contracts. Windows transparency, hotkey/tray feel, microphone,
Kokoro audibility, Discord live calls and ARM smoothness require
Pain's PC playtest. Nothing Windows-specific is claimed proven
until that test.

## Data and uninstall

Data lives in `~/.capri` (or `$CAPRI_HOME`): config, hidden learned
memory, permissions, runtime IPC state and logs without secrets.

1. `python -m capri autostart off`
2. Disable/remove the DeepWare companion plugin if installed.
3. Delete the extracted `capri` folder and `~/.capri`.

## Docs

- `docs/ONBOARDING-PLAN.md` — Capri 2.5 setup structure
- `docs/QUALITY-STANDARD.md` — animation quality reference
- `docs/reports/` — dated build, bug and premium-process reports
- `CHANGELOG.md` — version history
- `HANDOFF.md` — remaining proof and follow-up work

Tests: `python -m unittest discover -s tests -v`
Package: `python tools/package_capri.py`
