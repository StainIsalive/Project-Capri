# Handoff — what truly remains (for other coding apps)

Capri 2.5 is the full app build, tested headless; see CHANGELOG and docs/reports for current counts. Animation: 24 generated hand-animated clips at 24fps from Pain's references (no teeth; mouth open only per expression plan in docs/GENERATED-ART.md; docs/previews/*.gif for approval; excluded from zip). QA grades B-range overall; below B named: sad C+ (small/static), asleep C (squashed curl), colour-change C+ (flourish only, colour swap is engine preset), engine + interaction wiring + sectioned onboarding done. Uses audit: docs/USES.md. Keyframes: docs/KEYFRAME-PLAN.md. Onboarding: docs/ONBOARDING-PLAN.md. Rig: docs/RIG-FLAGS.md. Remaining work, in order, with acceptance criteria.
Read `docs/PAIN-ACTIONS.md` first: several items wait on Pain.

Window: on Windows `surface_ui.SurfaceUI` draws her; `ui_orb.OrbUI` is its
base class and fallback. Never set `-alpha` or `-transparentcolor` on that
window: they break `UpdateLayeredWindow`. Clip timing lives in the manifest's
`timelines` (built by tools/build_smooth_motion.py). Timelines with `of`
are other ways to play an action; `SurfaceUI._pick_way` chooses. The board
ride's motion is capri/ride.py and its drawings keep to the same beats.
After changing any drawing run `python tools/sharpen_drawings.py`: she is
drawn from the 528px copies in assets/character/sharp (named by checksum), and
a drawing without one shows as it is. It also turns a pink suit red.
AI video: tools/make_video_pack.py writes the shots, tools/runway_clip.py makes
one (dry run without --go; every --go spends Pain's credit, so ask first).
Speech in: capri/microphone.py + `speaking.SherpaAsrStt`. Unverified items: docs/reports/2026-12-31-natural-motion-and-look.md.

## Do-not-break rules

- Screen watching off = blind even when summoned; capture adapter
  never called (tested — keep the test green).
- No silent cloud escalation; `ask` surfaces a question first.
- No silent tool execution; once/forever grant or refusal.
- Brief replies by default (answer first, no filler).
- Never fake a capability: mock labels itself, missing pieces say
  so with the fix, untested-on-Windows is labelled as such.
- Verb stays `companion` (a `capri` verb shadows DeepWare's
  bot-name ask-alias — see ARCHITECTURE.md).
- Stdlib only unless Pain approves a dependency (ARM64 wheels).

## Remaining tasks

1. **Windows playtest fixes** (waits: PAIN-ACTIONS 1–2).
   Orb transparency/drag, tray callback window, hotkey conflicts,
   GDI capture correctness, SAPI, dshow mic name, autostart.
   Accept: Pain summons by hotkey+tray, drags/throws/edge-sits,
   chats via real Ollama, `companion say` works in DeepWare.
2. **Vision commenting** (waits: model choice, PAIN-ACTIONS 3).
   Send capture via `screen.bmp_data_url` to `vision_model`;
   pointing = vision coordinates → permission-gated `move_cursor`.
   Accept: with watching on, she comments on the real app; off,
   she refuses and capture is never called.
3. **Trained voice** (waits: dataset decision, PAIN-ACTIONS 5c).
   sherpa-onnx win-arm64 TTS adapter + KWS wake spotter replacing
   chunk-transcribe loop. Accept: her voice, offline, ARM64.
4. **Cloud provider wiring** (waits: PAIN-ACTIONS 5b). Config only
   + 429/backoff handling in CloudBrain. Accept: hard task asks
   first, escalates on yes, answer labelled cloud.
5. **Character art / material gaps** (waits: Smart, PAIN-ACTIONS 6).
   Current animation is generated hand-animated sheets cut/rigged/
   inbetweened (docs/GENERATED-ART.md), replacing exact-pixel rig
   clips that failed docs/ANIMATION-AUDIT.md. Redo candidates:
   sad, asleep, colour-change (below B). Accept: Pain approves
   GIFs, or names clips for redo.
6. **Calls behaviour** (waits: role decision, PAIN-ACTIONS 5d).
   OBS virtual camera scene + virtual mic route (verify ARM64),
   notes/speak-when-addressed per role. Accept: joins a real
   Meet/Zoom call in the chosen role, permission-gated.
7. **Memory ruling** (waits: PAIN-ACTIONS 5e). Export/delete-all
   only if Pain rules for it; otherwise leave hidden by design.
8. **Proactive reactions** (brief §2/§4): unprompted comments
   when screen watching on — needs rate-limit/politeness design
   with Pain first. Accept: she comments, never spams, off = silent.

## Open questions (brief §13, still open)

Tool regulations/stack for colleague; both machines' specs; local
+ cloud model choice; ask-vs-decide; voice training source;
default name (working name Capri, renameable); role split;
rig trigger map confirmation; call role.

## Run the tests

```
python -m unittest discover -s tests -v
python -m compileall capri tests deepware-plugin
```
