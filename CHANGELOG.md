# Changelog

## 2.5 — 2026-12-31 (audit: sharp, one outfit, better manners)
Every drawing has a clean copy at twice the size in
assets/character/sharp; the originals are untouched. Her suit is
red in every action (it was hair pink in the greeting, summon, walk,
drag and blush). A drawing that is missing no longer fails each
tick: she holds her last pose.
A drag or poke never talks over what she is already saying.
She steps aside for full-screen games, videos and slideshows and
comes back after; called up during one, she stays. A turned screen
or a changed display scale is followed.
Microphone problems are said once. "Copy what she said" is in her
right-click menu. Settings lost the "(Recommended.)" notes, the
repeated headings and the Tk icon. The setup test no longer
depends on what is installed on the PC.

## 2.5 — 2026-12-31 (talking to her works; the board ride)
Speech in was broken twice over: no speech model was installed, and
ffmpeg was asked for a microphone called "default", which Windows
does not have. Setup now offers Parakeet (482MB, free, offline,
fingerprint checked) and the default microphone is recorded
directly. With auto-send on she notices when you stop talking.
Stopping a recording no longer flashes a false error. Wake by name
now works with these ears, and ignores quiet rooms.
Her desk is her hoverboard: instead of only walking she rides it
(kickflip or near-fall), and it sometimes bumps her mid-yawn.
Sitting has no visible loop; every action ends before the next
starts; talking, listening and thinking happen on the board. All
clips share one flat-ink style. Walking keeps her height and place.

## 2.5 — 2026-12-31 (hand-drawn motion, real weight)
Idle and sitting no longer use invented in-between frames (they
smeared her legs). Idle, sitting, speaking, greeting and blush
play only real drawings, 12 a second, with unmoving parts locked.
capri/weight.py adds spring motion for drags, pokes, landings,
the pointer and the loudness of her own voice; it comes to rest.
With cloud "first", drag and poke remarks never call the cloud
live; light requests use gpt-oss-20b, which also covers for the
120b model when it answers HTTP 429.

## 2.5 — 2026-12-31 (cloud first, instant reactions, natural voice)
New cloud mode "first": every chat uses the cloud model, local
only when offline or without a key; Discord guests stay local.
Hosted requests now send a User-Agent (Groq answered 403 to
Python's default). Reactions are written ahead while idle
(ready_lines.json) so pokes answer at once. Speech keeps curly
apostrophes, dashes and ellipses, varies pace and pauses, and is
levelled. Tests can no longer write to the real ~/.capri.
Checked against real Groq replies: about a second each.

## 2.5 — 2026-12-31 (Gemma, faster prompts, real pitch)
Local chat model is now gemma3:4b in Pain's config (backup:
~/.capri/config-before-gemma.toml). Every request starts with
the same character text and later notes ride in the user turn,
so local models re-read only what changed. Voice pitch now
changes Kokoro's pitch, not its speed. Buttons under her fade
out while unused. Voice samples: docs/previews/voices.

## 2.5 — 2026-12-31 (natural motion, Windows fixes, new look)
New per-pixel-alpha window (smooth edges, correct DPI size,
refresh-synced), icon dock, rounded bubble, rebuilt settings
window, pose timelines with springs instead of dissolves,
phrase-by-phrase speech, model kept warm, Windows bug fixes.
CAPRI_RENDERER=tk forces the old window. Report
docs/reports/2026-12-31-natural-motion-and-look.md.

## 2.5 — 2026-12-31 (Kokoro still failing / SAPI lang)
Pain repeat voice-test: No lexicon, pitch=0, PowerShell NOT
FOUND, SAPI "'speak' requires attribute 'lang'". SSML now
xml:lang="en-GB"; PowerShell discovery checks System32;
Kokoro model-dir normalisation, config-object lexicon
verification/repair, lang="en" retry on empty generation,
voice-test build/model/lexicon/sherpa diagnostics; senses
setup offers pitch 2 recommended. 5 new tests; 437/437.
Report docs/reports/2026-12-31-kokoro-still-failing.md.

## 2.5 — 2026-12-31 (Kokoro lexicon fix)
Pain voice-test exit 2: lexicon unavailable, token conversion
failed, sampling rate not specified. Capri never passed
lexicon= to OfflineTtsKokoroModelConfig. Now passes
lexicon-us-en/gb-en + lexicon-zh by voice, tokens, voices,
espeak-ng-data, complete dict_dir; readiness/archive/model
verification require lexicon; speaker id from voice name;
sample rate from generated audio/model (24000 documented
fallback); empty generation plain failure; generated WAV
verified. 6 new mock tests; 432/432 full suite. Report
docs/reports/2026-12-31-kokoro-lexicon.md.

## 2.5 — 2026-12-31 (brain repair)
Pain onboarding false failures fixed: DeepWare deepware-coder
vs Ollama deepware-coder:latest now resolves :latest alias and
auto-suggests/adopts exact installed model (qwen2.5-coder:3b
listed exact); brain check passes. CAPRI_CLOUD_API_KEY missing
from current terminal now distinguishes terminal / Windows
user / Windows machine env, adopts matching DeepWare env alias
or DPAPI-stored key in memory only (secret never shown/stored),
guided setx repair plain (close/reopen terminal). Doctor Cloud
row scopes + Brain check row; system scan same distinction.
17 new tests; 426/426 full suite (workspace TMPDIR; /tmp tmpfs
space failures named in report). Report
docs/reports/2026-12-31-brain-repair.md.

## 2.5 — 2026-12-31 (native director integration)
Native director video is now the actual source frames for
summon/greeting/speaking/blush/walking/dragging (was key-sheet
morphs with native only as GIF proof — walking feet read
deleted). Desk grade/scale H248 bottom255 cx132, 60fps
flow-warp inbetweens, feet preserved, dragging unclipped.
Idle/sitting remain native desk. Speaking-desk/transition-desk
listed proof-only with reasons. Version 2.5 in package.
409/409 tests. Report
docs/reports/2026-12-31-native-director-v25.md.

## Capri 2.5 — 2026-12-31 (full-app onboarding upgrade)
No longer skeleton: version 2.5 in package/onboarding/settings/
doctor/launcher/plugin/sidecar/report and canonical
`capri-2.5.zip` (historical skeleton zip kept as byte-identical
compatibility alias). Setup version 3 triggers fresh onboarding
with choices preserved. System scan first (computer/display/disk/
assets/DeepWare/Ollama/DNS/masked env vars/audio/voice/Node),
plain numbered outcomes + recommendations for coded choices,
skip/quit/resume, live brain+voice+summon review, review-skip no
longer marks complete, name/local-model/cloud-URL validation,
save failures surfaced. Settings naturally grouped with intros,
defaults and recommendations; 92/93 config fields mirrored.
Report: docs/reports/2026-12-31-capri-2.5-onboarding.md.
Targeted 96/96; clean-extract 48/48. Full suite snapshot
401 tests with 7 failures + 1 error in concurrent native
animation/drag work, named in report.

## Unreleased — 2026-12-31 (colour/scale desk reference)
All clips graded to sitting-at-desk idle (sat0.974 val0.910
magenta RGB232,6,111), upright scale/anchor normalized
H248 bottom255 cx132, huge twitchy shadow removed (off by
default, migration notice, opt-in fixed 68x8 subtle).
Exact scaling table + gate fails (walking H252.5, colour
sampling) in docs/reports/2026-12-31-colour-scale-reference.md.
394/394 tests.

## Unreleased — 2026-12-31 (bug audit + zero lag)
Pain fluid animation with ~1s pauses at size_scale=1.5:
304px display paid 245ms antialiased resize/frame on the prep
worker (tick median 37ms, max 325ms). Fast segment resize
2.5ms, resident idle+greeting+summon cache 448 + rolling
lookahead, separate blend cache, one PhotoImage/visible tick,
hidden prep, no in-tick encode, canvas itemconfigure storm
removed, wake gap/backoff, broken-model circuit breaker.
Steady tick scaled median 0.86ms max 2.1ms, frame changes
599/600. Critical fixes: cloud=off hosted leak, free-endpoint
host spoof, ask-override permissions, once-grant race, secret
env collisions, memory overlap/secrets, IPC bounds, tool
atomicity. 10 new tests. Report
docs/reports/2026-12-31-zero-lag-audit.md.

## Unreleased — 2026-12-31 (lag + matte crash, step 1)
Pain laggy + Thread KeyError: 0 in matte + SAPI pitch=0.
Unlocked shared pixel-map cache raced between warm threads
(reproduced; cache grew to 139k): per-cache lock, local
snapshot, bounded eviction. Idle-desk 216 frames exceeded
160-frame caches (constant re-decode/re-encode): caps 240,
RGBA/source cut. Three warm thread paths replaced by one
prioritised paced prep worker, failures contained/logged once.
Pitch 0 -> +2 one-time migration; PowerShell CategoryInfo
dumps stripped plain. 7 new tests; 376/376 full suite. Report
docs/reports/2026-12-31-lag-matte-crash.md.

## Unreleased — 2026-12-31 (Kokoro install fix)
Pain setup senses install died curl exit 23: ~/.capri/voices
did not exist. Voices folder is now an explicit plan step and
created defensively before download/extract; download resumes
(curl -C -) and retries, partial kept / error-page refetched /
resume-refused fetched fresh, disk-space precheck; archive
verified (size/tar/unsafe paths/expected files) before extract,
extracted model verified, sherpa import verified after pip,
voice-test actually runs and must report Kokoro not SAPI;
plain errors with exact retry. 13 new temp-dir regression
tests; 369/369 full suite. Report
docs/reports/2026-12-31-kokoro-install-fix.md.

## Unreleased — 2026-12-31 (quality standard + hero idle desk)
Pain: native director GIFs are the quality standard; favourite
idle sitting on a floating desk. docs/QUALITY-STANDARD.md set;
three planned native clips (idle desk loop, stand<->sit-desk
transition, speaking/yawn/blush from desk); idle+sitting
integrated 60fps desk frames, white edge 0, blink-teleport
bug fixed. Report docs/reports/2026-12-31-quality-standard-idle-desk.md.

## Unreleased — 2026-12-31 (fresh onboarding after update)
Pain: "should just restart Capri setup after next update."
Package SETUP_VERSION=2 vs config setup_version (legacy=0):
bump triggers fresh onboarding on first run, existing choices
kept as defaults plainly shown, env keys never stored/shown,
dangerous hotkeys migrated, skippable/resumable, voice-test +
summon verify at review. 354/354 tests; report
docs/reports/2026-12-31-fresh-onboarding.md.

## Unreleased — 2026-12-31 (crash + voice migration)
Pain traceback float root.after TclError; Voice OFF legacy
speak_replies=false. after_ms() int helper on all Tk timers
(AST audit test), one-time voice migration ON with notice,
explicit off sticks. 337/337 tests; report
docs/reports/2026-12-31-crash-voice-migration.md.

## Unreleased — 2026-12-31 (anatomy/silhouette/zappy hair/blush)
Pain: proportion, anatomy, clear silhouette; hair zappy upward
like references, physics only dragged; blushing when
embarrassed/shy; visibly different at true size; no teleport
starts, transition breakdowns. Locked tall anatomy sheets,
25 clips/2,465 frames at 60fps, blush clip + face-box cheek
overlay with generated shy lines, neutral/anticipation starts
with breakdown flow-warps and centre-travelling clip blends.
330/330 tests; report docs/reports/2026-12-31-anatomy-blush.md.
Premium gate held: Pain declares after Windows test.

## Unreleased — 2026-12-31 (performance/lag + original colour)
Pain: "what would make it lag? did you check that?" + colour
ruling: character original colour only, custom colour text
box/UI only. Palette decode/matte fast paths (decode 46-94ms ->
0.8ms), manifest 395ms -> 9.8ms, persistent canvas scene,
bounded LRU caches (worst ~123MB, was >300MB per-palette),
paced round-robin preload warming PNG bytes, one PhotoImage
pre-created per tick with headroom, first frame at init, lazy
settings tabs (953ms -> 45ms), adaptive quality governor,
character recolour removed from render/preload. 8 perf
regression tests; report
docs/reports/2026-12-31-performance-lag.md. Premium gate held:
Pain declares after Windows test.

## Unreleased — 2026-12-31 (hotkey migration)
Pain: hotkey still ctrl+c. Dangerous everyday keys now migrate to
safer combos on config load, startup and save (ctrl+c ->
ctrl+alt+c, ctrl+t -> ctrl+alt+t), plain notice printed + logged +
doctor + Settings banner, persisted. Kept only with recorded
explicit-keep override (setup 'keep' / Settings confirm);
settings unchanged-dangerous exemption removed. 12 new tests;
report docs/reports/2026-12-31-hotkey-migration.md. Premium gate
held: no zip/Desktop claim, Pain declares.

## Unreleased — 2026-12-31 (personality generated, not canned)
Pain: responses seemed set, "ah you again" spam. Greetings,
drag/poke reactions, screen comments, own-initiative and the cloud
question are now model-generated fresh in her personality from
context (nap/absence/time/app/drag speed/repeat/history/memory),
anti-repeat validated against persisted recent lines (anchor
phrases rejected, retry on repeat), async so summon/drag never
wait, fast route local or Groq only in decide mode. Pools are
offline fallback only, enlarged, shuffle-bagged, labelled
fallback-offline in status/log; brief lines are prompt style
anchors only. Settings: generated_reactions +
reaction_timeout_seconds. 14 new tests; proof transcript
docs/previews/personality-generated-transcript.md; report
docs/reports/2026-12-31-personality-generated.md. Premium gate
held: no zip/Desktop claim, Pain declares.

## Unreleased — 2026-12-30 (premium feel polish)
Pain free latitude to make it feel premium. Summon/hide fade+rise
transitions (reduce-motion honoured), bubble punctuation rhythm +
reading-time holds + entrance pop, icon hover/press micro-interactions
+ hover labels, thinking spinner arc + elapsed, real CC0 Kenney
recordings per interaction (assets/sounds/, licence bundled, user
overrides in ~/.capri/sounds, volume/on-off customisable), cursor
feedback (hand/grab), layered soft shadow, tray own-face icon +
right-click hide, first-summon hint in her voice, onboarding/settings
welcome in character, errors in character. Report
docs/reports/2026-12-30-premium-feel.md. Premium gate held: no
zip/Desktop claim, Pain declares.

## Unreleased — 2026-12-30 (fidget/inconsistency root fix)
Pain: still fidgety/inconsistent; more frames, cleaner lines, full
latitude for premium. All clips 48fps doubled inbetweens (same
durations), clean-line pose pass (median+64-colour flatten, alpha
contour), 6f dissolve ghost -> 4f warp-blend, runtime morph holds
solid 55% of slot (blend duty 73%->32%), secondary bob removed/
calmed. Proof docs/previews/fidget/ side-by-side + slowed; report
docs/reports/2026-12-30-fidget-inconsistency.md. Premium gate held:
no zip/Desktop claim, Pain declares.

## Unreleased — 2026-12-30 (size consistency)
Pain: "size should be consistent too". Canonical standing
height 292px; pose families share one slot height (sitting/yawn
252, sad/spin/poke/jump 288), pointing width-cap shrink fixed,
+-3% size gate in builder + tools/audit_size.py + tests.
Proof docs/previews/size-before-after.png; report
docs/reports/2026-12-30-size-consistency.md. Premium gate held:
no zip/Desktop claim.

## Unreleased — 2026-12-30 (UI chrome, settings, speech, bubble, hotkey repeat)

Pain: message icon opens the bar, microphone records, settings has
all settings; speech errors plain; bubble text never spills; held
hotkey fired ~40x. Icon row (message/mic/settings/hide), settings
window with every setting plainly labelled + defaults marked +
live apply, MicRecorder with level/time/stop/cancel + transcript
review, paginated auto-size bubble, MOD_NOREPEAT + gap debounce,
dangerous-key warnings everywhere. 22 new tests; proof
docs/previews/ui-chrome-settings.png; report
docs/reports/2026-12-30-ui-settings-speech.md. Premium gate held:
no zip/Desktop claim.

## Unreleased — 2026-12-30 (best speaking, free + paid)

Pain: best speaking apps by default; access to both free and paid.
Auto = best free detected (Kokoro-82M via sherpa-onnx TTS, Hex
ears, sherpa ASR, whisper/SAPI labelled fallbacks). Paid
ElevenLabs/OpenAI/Azure TTS and OpenAI/Deepgram/Azure STT plus
paid brain cloud accessible only by explicit Settings/setup choice
with own key via env-var name, plain costs, free fallback on
failure/quota; automatic switching free-only. Guided Kokoro
install (~132MB) consent-gated, voice picker, preview via
voice-test. 13 new tests; report
docs/reports/2026-12-30-best-speaking.md. Premium gate held.

## Unreleased — 2026-12-30 (personality)

Pain: "it isn't talking in the personality i gave it". Root causes:
four-line label prompt with no examples, default sampling, greeting
settings never wired into Presence, silent poke, screen comment
that never commented, voice diluted by context order. Fixed: strong
character prompt + few-shot examples + voice reminder before every
user turn, temperature/token-cap sampling (local + Groq), context
greetings (nap/return/repeat/time, no repeats), poke lines,
app-aware screen comments + own initiative (screen-on only),
in-character errors, customisable teasing/notes/own-initiative/
personality heat in settings + onboarding. 15 new tests. Report:
docs/reports/2026-12-30-personality.md. Live-model proof pending
Pain's PC; zip held for premium gate.

## Unreleased — 2026-12-30 (premium drag physics)

Hair/body obey drag direction: four hair clusters + limbs as
spring-dampers (lag, trailing-side stretch, face-safe fringe),
body pendulum about the grab pivot, motion-axis squash/stretch
capped 7%, release overshoot/settle, throw streaming, bounce
impulses. Strip-mesh warp of the frame art (stdlib, ~2-4ms,
colour-exact, no seam cracks, no cut-out jump: max centroid
delta 1.58px/frame in proofs). 21 drag tests + Xvfb UI smoke.
Report: docs/reports/2026-12-30-drag-physics.md. Windows feel
proof pending Pain; zip held for premium gate.

## Unreleased — 2026-12-30 (premium animation art)

Flat-cel premium sheets e-k (no glitter, bigger face, no teeth,
mouth plan), weakest clips redone with 3-6 drawn poses incl.
breakdowns, blink in idle, yawn in sitting, crossfade inbetweens
(no cut-out jump), boil removed, truecolour frames, layered
hair/face/body art for drag physics. Gates PASS. Report:
docs/reports/2026-12-30-premium-art.md. Pain GIF approval pending;
old-art clips still to match.

## Unreleased — 2026-12-30 (Discord call presence, checkpoint)

Pain chose Discord first, own tile, free. Capri can join a voice
channel as her own bot (avatar from the model sheet), hear each
speaker, transcribe locally (Hex first, whisper fallback), answer
when addressed by name, and be interrupted mid-sentence
(barge-in pauses instantly; "uh-huh" resumes; real interruption
stops her and she answers it). Announcement on join, leave by
voice/CLI/DeepWare, join permission once/forever gate, token via
env var name only, onboarding section + doctor rows, CLI
`capri discord setup/status/join/leave` (+`--mock` pipeline test).
Transport is an isolated Node sidecar (@discordjs/voice, DAVE
send+receive); discord.py receiving has no stable DAVE support
and its PyNaCl pin has no win_arm64 wheel, so the Python
transport is a documented fallback only. 42 Discord tests;
independent bug audit fixed 9 critical/high groups after tests.
**Checkpoint only: zip release held for the premium animation
gate; live Discord/Windows ARM proof pending Pain.** Report:
docs/reports/2026-12-30-discord-calls.md. Steps:
docs/DISCORD-CALLS.md.

## Unreleased — 2026-12-30 (voice out: she speaks aloud)

Pain: "i can't hear her speak". Root causes: speak_replies
defaulted off, greeting was never spoken, sounds_enabled was
ignored, voice_pitch stored but unused, voice-selection failure
swallowed, doctor implied OK from OS alone. Now: speaks greeting
+ replies by default (sounds + speak_replies gate), async
VoiceOut queue (no UI/brain blocking, speaking clip ends on real
speech completion), pitch via SSML prosody, voice_volume config,
`python -m capri voice-test`, truthful doctor probe (PowerShell,
installed voices, selected voice), errors logged + shown in her
bubble + status, startup prints Voice ON/OFF with fix. Report:
docs/reports/2026-12-30-voice-out.md.

## Unreleased — 2026-12-30 (summon fix + release audit)

Pain live: hotkey press did nothing. Root cause: WM_HOTKEY was
read at MSG offset 4 instead of 8 on 64-bit, so it never matched.
Fixed with a proper ctypes MSG struct. Also: tray icon actually
started (message-only window), hide + push-to-talk hotkeys
registered, IPC companion summon/hide now show/hide the window,
all off-thread paths enqueue to the Tk main thread (no
root.after from hotkey/tray/IPC/wake threads), startup prints
real registration results with GetLastError, `run --show` starts
visible, start_corner honoured + offscreen clamp, autostart
command cds to the project, stale-lock access-denied handled,
wake name word-boundary match, hotkey distinctness normalised.
83 tests passing on Linux; Windows paths still untested on
Pain's PC until his run.

## Unreleased — 2026-12-30 (cloud key safety)

Pasting an actual API key at the cloud_api_key_env prompt (which
asks for an environment variable NAME) is now refused in setup and
config validation: key-like values (gsk_/sk- prefixes, long tokens)
are never echoed or stored, with plain setx CAPRI_CLOUD_API_KEY
guidance. Doctor flags a key-like stored value without printing it.
Fake-key tests added.

## Unreleased — 2026-12-30 (zip optimisation)

Zip was 72MB, over the 50MB direct-to-PC write limit. Now ONE
stored preset (glitter-riot, 625 unique frames; duplicate held
frames stored once, referenced via manifest frame_files) and
imperial / toxic-ice / custom colours are runtime recolours of
the stored frames. No frame shrunk, no extra posterisation;
recolour verified against the old stored presets at window size.
70 tests passing on Linux.

## Unreleased — 2026-12-30 (generated hand-animated GIFs)

Pain: exact pictures not required — "generate gifs using the images
that doesn't read like ai but hand animated"; then "take out the
teeth and over expressive faces... mouth open only when shocked,
talking, stretching e.t.c". Previous exact-pixel clips failed
docs/ANIMATION-AUDIT.md (face unreadable, hair blob, fragments).
Now: generated model/key-pose sheets (docs/GENERATED-ART.md,
expression plan per clip, zero teeth), 24 clips x 3 colour
variations = 2898 frames at 24fps, fragments ~0, face/silhouette
readable at 224px. QA grades B-range overall; below B named for
Pain: sad C+, asleep C, colour-change C+. 69 tests passing on
Linux; Windows floating window still untested. Final zip also
written to Pain's Desktop (Desktop\capri-skeleton.zip).

## Unreleased — 2026-12-30 (flagged rig, keyframes, onboarding)

Pain: "flag the legs, flag the hands, the hair and try again. it
should look more natural" + 5 extra poses (standing/crouch/lying/
reach/perch) + "make the animation look very fluid. generate
keyframes and inbetweens" + hotkey/everything customisable on first
onboarding. Now: 16-part flagged rig x 7 poses, 24 keyframed
interactions at 24fps (poke, nod-yes, shake-no, yawn, stretch,
look-around added; boredom fidgets wired; click her = poke),
2898 frames x 3 colour variations, scale normalised across poses,
sectioned onboarding wizard with hotkey validation/conflict test,
docs/USES.md brief audit. 69 tests passing on Linux;
onboarding fixes from Pain's live run: Groq preset prefilled in
brain setup (fallback OpenRouter/local noted), everyday-breaking
hotkeys (ctrl+c/v/x/z/a/s/f etc.) warn plainly with a safer
suggestion and need explicit 'keep' override; Windows
floating window/tray/hotkey/voice/screen still untested.

## Earlier 2026-12-30 (animation)

Pain rejected the polygon placeholder ("do not make it look like
this… keep it like the design i sent… just animate it"). Polygon
deleted. Capri is now animated from Pain's sent design itself:
cutout/rig from his two images, 18 interaction clips (summon,
greeting, idle, sitting, walking, listening, speaking, thinking,
working, pointing, excited, done, sad, dragging, asleep, waking,
hide, colour-change) x 3 colour variations = 840 frames, preview
GIFs in docs/previews/ for Pain's approval. Floating-window engine:
crossfades, drag/throw/edge physics, shadow, glitter particles,
speech bubble; every interaction wired to its clip with priority/
queue/interruption rules. Three user-adjustable colours (mane/
face/outline; Glitter Riot / Imperial / Toxic Ice; setup, CLI,
right-click picker, custom hex recoloured at runtime). DeepSeek
Harness brief evaluated as SPECULATIVE ONLY — not integrated
(docs/speculative-deepseek-harness.md). 52 tests passing on Linux;
floating window still untested on Windows.

## 0.1.0 — 2026-12-30

First build. Separate floating process bridged to DeepWare
(shared Ollama brain, `companion` plugin verb, allowlisted
`--exec` bridge). Presence/personality/memory/permissions/tools,
animation engine driving placeholder orb (8 rig states, trigger
map, drag physics, sprite player), screen gate + GDI capture,
SAPI out / whisper.cpp push-to-talk in / gated wake-name, tray +
hotkey via ctypes, cloud router (off by default), meeting-link
join, setup/doctor, logging/lock/autostart, Capri.bat.
Windows routes implemented but untested on Windows; trained
voice, character art, cloud provider and call role are seeds
(adapter + spec + acquisition draft). 33 tests passing on Linux.

- 2026-12-30 premium art pass 2: C+ clips + flat greeting/listening/working/done/poke, blink single-source, asleep breath sync, walk 32f stroll. Report docs/reports/2026-12-30-premium-art-pass2.md. No release pending Pain premium declaration.

## Director Cut + fresh onboarding (2026-12-31)
- Expressive hero animation integrated 60fps; native video proof sequences.
- Setup version 2 fresh onboarding after update with voice/summon verify.
