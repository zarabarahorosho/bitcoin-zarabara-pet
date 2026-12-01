<div align="center">

# BITCOIN ZARABARA

**A little dachshund. A little laptop. A companion for your Codex sessions.**

<img src="previews/waving.gif" width="192" height="208" alt="Bitcoin, a chocolate dachshund with a blue collar, waving beside his laptop">

[Русский](README.ru.md) · [Download ZIP](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/releases/latest) · [Installation](#installation-windows) · [Report a problem](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/issues)

[![Package checks](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/actions/workflows/check-package.yml/badge.svg)](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/actions/workflows/check-package.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-gold.svg)](LICENSE)

</div>

Meet **Bitcoin**, my chocolate dachshund, reimagined as an animated desktop pet. He blinks, waves, types on a tiny laptop and reacts to your work. His blue collar and Bitcoin medallion are part of his character — this is a pet, with no cryptocurrency or wallet functionality.

Created by **Vladimir Sushkov / ZARABARA**, with AI-assisted artwork and packaging. This is an independent community project, not an official OpenAI product.

## See him move

| Taking a moment | Working | Celebrating |
| :---: | :---: | :---: |
| ![Blinking](previews/idle.gif) | ![Typing](previews/running.gif) | ![Jumping](previews/jumping.gif) |

## What you get

- Nine animation states: idle, moving right/left, greeting, jumping, error, waiting for input, working and review.
- 57 animation frames, 16 gaze poses and a neutral pose: 74 occupied cells.
- A transparent **v2 WebP atlas**, 1536 × 2288, with 192 × 208 cells.
- A PowerShell installer with SHA256 checks, a dry run and backups before replacement.
- Local files only: no API keys, account access, telemetry or network calls in the installer.

The host application chooses the active state and displays notifications. The pet package does not implement its own notification service.

## Installation (Windows)

Tested with the Windows **OpenAI.Codex package 26.1120.6357.0**. Your application must support local v2 custom pets; availability and settings may differ between releases. This package is not a ChatGPT Work Pets cloud upload.

1. Download `BITCOIN-ZARABARA-PET-v1.0.0.zip` from [Releases](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/releases/latest).
2. If Windows marks the downloaded ZIP as blocked, use **Properties → Unblock** before extracting it. Extract the archive.
3. Open PowerShell in the extracted folder. Preview installation:

   ```powershell
   .\Install-Pet.ps1 -WhatIf
   ```

4. Install:

   ```powershell
   .\Install-Pet.ps1
   ```

5. Select **BITCOIN ZARABARA** through your application's pet selector. Installation copies the package; it does not change your selected pet automatically. Settings labels vary by application version.

If it is already installed, preview the replacement with `-Replace -WhatIf`, then use `-Replace` to install with a dated backup. If your device policy blocks scripts, use the manual method below instead of changing that policy.

### Manual installation

Copy the complete `pets/bitcoin-zarabara` folder into your Codex home's `pets` directory:

```text
%USERPROFILE%\.codex\pets\bitcoin-zarabara  pet.json
  spritesheet.webp
```

If `CODEX_HOME` is set, use its `pets` directory instead. Keep both files together and preserve `spriteVersionNumber: 2` in the manifest. The same package layout may work on other platforms with v2 support; macOS and Linux have not been tested for this release.

If the pet does not appear, check the two files, manifest version and your host application's local-pet support. Consider a normal application restart **after other tasks have finished**.

### Restore or remove

Switch to another pet first. Move only `bitcoin-zarabara` out of the host's `pets` directory to remove it without losing the files. Restore that folder or rerun the installer to bring it back. Replacement backups are stored outside `pets`, under the Codex home's `pet-backups` directory. Built-in pets are not modified.

## Validation and known limits

The official bundled `hatch-pet` v2 validator passed without errors or warnings. The pet was observed on a Windows desktop with a current-task notification. Installation into an isolated folder and copying by SHA256 were tested. CI checks the public package and installer on Windows.

A full app-restart test and every runtime state/notification combination have **not** been verified. See [TESTING.md](TESTING.md). Original dog photographs and original generation files are not included. The repository contains the finished artwork and previews needed to use the pet.

## Questions and community

[Ask a question](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/discussions/categories/q-a) · [Share your setup](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/discussions/categories/show-and-tell) · [Report a bug](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/issues/new/choose)

English and Russian are welcome. Download the ready-to-install ZIP from [the latest release](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/releases/latest).

## Make it better

Found a clipping problem, a compatibility issue or a motion that feels wrong? [Open an issue](https://github.com/zarabarahorosho/bitcoin-zarabara-pet/issues) with your application version and a short description. Contributions are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md).

If Bitcoin makes your coding day a little better, a **Star** helps other people discover him. You can also follow [@zarabarahorosho](https://github.com/zarabarahorosho) for future ZARABARA projects.

## ZARABARA

I build practical tools with AI: video, transcription, content workflows and small desktop companions. Public releases will appear here as they are ready.

[Talk to Vladimir](https://t.me/zarabarapro) · [News](https://t.me/zarabarahorosho2017) · [YouTube](https://www.youtube.com/@zarabara_horosho) · [VK](https://vk.com/zarabarahorosho)

## License

[MIT](LICENSE). You may use, modify and share this package under the license terms. OpenAI's original `hatch-pet` scripts are not distributed in this repository. OpenAI, Codex and GitHub names belong to their respective owners; no endorsement is implied.
