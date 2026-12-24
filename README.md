<div align="center">

<img src="Resources/purr_app_logo.png" alt="Purr" width="160" height="160">

# Purr

**Hold a key. Speak. Your words type into any text field - 100% local, on-device**<br>
Dictation, meeting notes and voice editing that run entirely on your Mac.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![macOS 14+](https://img.shields.io/badge/macOS-14%2B-black?logo=apple)](#requirements)
[![Apple Silicon](https://img.shields.io/badge/Apple%20Silicon-arm64-orange)](#requirements)

[![As seen on Open Source Alternatives](https://www.opensourcealternatives.to/badge-osa.svg)](https://www.opensourcealternatives.to)

<a href="https://trendshift.io/repositories/67220?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-67220"><img src="https://trendshift.io/api/badge/trendshift/repositories/67220/daily?language=Swift" alt="iamarunbrahma/purr | Trendshift" width="250" height="55"/></a>

</div>

## Video Demo

https://github.com/user-attachments/assets/78a4fbca-b187-4965-b801-5f5d4ee1b128

## Features

- **Dictate** into any text field. Hold a key, talk, let go.
- **Smart Typing** types as you speak instead of waiting for you to let go.
- **Meetings** is a private AI notetaker that records your mic and your Mac's audio with no bot joining the call, labels who said what, and saves Markdown notes with an optional summary.
- **Voice Edit** rewrites selected text when you say what to change.
- **Languages**: English by default, about 100 for dictation with Whisper, and 28 for meetings.
- **Voice commands** for punctuation, new lines and "scratch that", plus your own.
- **Vocabulary** listens for the names and terms you add, fixes words it keeps mishearing, and drops "um" and "uh".
- **Works offline**, no account, no cloud, no telemetry, completely private.

## Screenshots

<p align="center">
  <img src="Resources/screenshots/setup-engine.png" width="49%" alt="Setup: choosing Parakeet or Whisper">
  <img src="Resources/screenshots/setup-permissions.png" width="49%" alt="Setup: Microphone, Accessibility and System Audio access">
  <img src="Resources/screenshots/settings-general.png" width="49%" alt="General settings">
  <img src="Resources/screenshots/settings-meetings.png" width="49%" alt="Meetings settings">
  <img src="Resources/screenshots/settings-vocabulary.png" width="49%" alt="Vocabulary settings">
  <img src="Resources/screenshots/settings-models.png" width="49%" alt="Models settings">
</p>

## Install

Download `Purr.dmg` from the [latest release](https://github.com/iamarunbrahma/purr/releases/latest), open it and drag Purr into Applications.

Or build it from source (needs Xcode):

```bash
git clone https://github.com/iamarunbrahma/purr.git
cd purr
make app
mv dist/Purr.app /Applications/
open /Applications/Purr.app
```

On first launch, a short setup picks the speech engine, downloads its model (about 450 MB for Parakeet) and asks for Microphone and Accessibility access. Then click into any text field, hold **Right Option**, speak and let go.

Full guide: [How to use Purr](https://purr.arunbrahma.com/how-to-use-purr).

## Hot Keys

| Mode       | Default      | Behavior                                           |
| ---------- | ------------ | -------------------------------------------------- |
| Dictate    | hold right ⌥ | Hold to talk, release to type.                     |
| Meeting    | ⌃⌥ M         | Tap to start and stop. Records mic + system audio and labels remote speakers. |
| Voice Edit | ⌃⌥ E         | Select text, hold, say the change, release.        |

Meeting and Voice Edit are off until you turn them on in Settings. Each mode has a few other keys to pick from, and Dictate can also start and stop with a tap.

While dictating, say "comma", "period", "question mark", "new line", "new paragraph" or "scratch that". Add your own commands in **Settings > Vocabulary**.

## Requirements

- An Apple Silicon Mac with macOS 14 or later.
- macOS 14.2 or later to record the other people on a call.
- For summaries and Voice Edit, Apple Intelligence on macOS 26, or Gemma 4 E2B (a 3.35 GB download) on any version.

## FAQ

<details>
<summary><strong>Does my audio leave my Mac?</strong></summary>

No. Purr works completely offline and locally on your Mac. Recording, transcription, and text summarization all run locally on your Mac. Purr only needs internet connectivity to download models and to update Purr to a newer version, if available.

</details>

<details>
<summary><strong>What languages can I dictate in?</strong></summary>

Parakeet engine supports English only. With Whisper engine, the Tiny (English) and Base (English) models support English only, whereas Base, Small, Large V3 and Large V3 Turbo support about 100 languages, including English.

</details>

<details>
<summary><strong>How does Purr record and transcribe a meeting?</strong></summary>

Purr listens to your microphone and your Mac’s system audio, then transcribes both with echo cancellation and speaker diarization. When you join a call on Zoom, Google Meet, Teams or any other app, Purr picks up the meeting audio, and no bot joins the call. Remote participants are transcribed and labeled too: you are You, and the others are Speaker 1, Speaker 2 and so on (macOS 14.2 or later; on 14.0 and 14.1 only the mic is recorded). Purr can also generate [minutes of the meeting](https://purr.arunbrahma.com/meeting-notes-mac) with key decisions and action items.

</details>

<details>
<summary><strong>Why can’t I see Purr’s icon in the menu bar?</strong></summary>

On notched MacBooks the icon hides behind the notch when the menu bar is crowded. Hold Command and drag to reorder, quit a few menu bar apps, or use [Ice](https://github.com/jordanbaird/Ice) / Bartender to manage overflow. On macOS 26, also check that Purr is allowed in System Settings › Menu Bar.

</details>

<details>
<summary><strong>How much disk space does Purr need?</strong></summary>

Parakeet, the default, is about 450 MB and downloads during setup. The rest download only when you turn on what needs them: Smart Typing adds about 220 MB, words you add in Vocabulary about 100 MB, meetings in other languages about 630 MB, and Gemma 4 E2B, for summaries and Voice Edit, 3.35 GB. Whisper models run from about 140 MB to 950 MB. Settings › Models lists each one and can delete it.

</details>

<details>
<summary><strong>How do I update Purr?</strong></summary>

After setup, Purr asks whether to check for updates daily and install them for you. You can also click Check for Updates in the menu bar at any time.

</details>

<details>
<summary><strong>Why does the menu say Permissions Needed?</strong></summary>

Purr has lost Microphone or Accessibility access, usually because it was turned off in System Settings. Click Permissions Needed to turn it back on.

</details>

## License

Purr is MIT licensed. Copyright (c) 2026 Arun Brahma. See [LICENSE](LICENSE).

Models download on first use, are never bundled, and keep their own licenses:

- **Parakeet TDT v2** (NVIDIA, via FluidAudio): CC-BY-4.0
- **Parakeet Ultra** (moondream's post-training of NVIDIA's Parakeet TDT v3, via FluidAudio): CC-BY-4.0
- **Whisper** (OpenAI, via WhisperKit): MIT
- **Gemma 4 E2B** (Google): [Apache-2.0](https://www.apache.org/licenses/LICENSE-2.0)

Bundled code:

- **WhisperKit** (Argmax): MIT
- **FluidAudio** (FluidInference): Apache-2.0
- **llama.cpp** (ggml-org): MIT
- **SpeexDSP** (Xiph.Org): BSD-3-Clause, for echo cancellation in meetings
