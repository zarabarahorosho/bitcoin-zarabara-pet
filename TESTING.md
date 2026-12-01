# Validation

Release 1.0.0, prepared 2026-12-01.

- Host observed: Windows, OpenAI.Codex 26.1120.6357.0.
- Official bundled hatch-pet `validate_atlas.py --require-v2`: passed, no errors or warnings.
- Transparent RGBA WebP: 1536×2288; 8 columns × 11 rows; 192×208 cells.
- Manifest v2, package SHA256, complete required cells and transparent unused cells: passed.
- 57 animation frames, 16 gaze poses, one neutral pose.
- Windows desktop rendering and a current-task notification: observed.
- Installer dry run, isolated installation and matching copies: passed locally.
- Repository CI tests the manifest, hashes, previews, dry run, install, replacement and backup without writing to the real Codex home. Check the Actions badge for the current result.

Not yet verified: persistence after a host restart, every application-driven state and completion/approval notification, macOS/Linux behavior, independent semantic review of every gaze pose, and a load/performance benchmark. Preview GIFs are extracted from the delivered atlas; their presence alone does not establish perfect playback quality.

The art was already installed when this publication workflow began. It has not been regenerated or silently altered for publication.
