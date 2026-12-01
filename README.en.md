# waqqad-agent-skills

[العربية](./README.md) | **English**

Central, lightweight Agent Skills hub for **Antigravity**, **Gemini CLI**, and **OpenCode**.

Any AI coding agent can read [`SETUP.md`](./SETUP.md) and install the exact skill profile for the current machine without pulling heavy dependencies onto low-RAM hardware.

## Design Principles

- **Upstream-first (no stale copies):** Third-party `SKILL.md` files are never vendored into this repository. Only upstream install commands and profile manifests live here.
- **Hardware-aware profiles:** Local machines (e.g. Linux Mint XFCE, 4 GB RAM, 30 GB partition) stay lean. Heavy rendering and typesetting stacks (Remotion, headless Chromium, Manim, TeXLive) are isolated strictly to `cloud-lab`.
- **Personal skills separated:** Custom, first-party skills (such as `maqama-video` and future Arabic RTL localization skills) live under [`custom-skills/`](./custom-skills/).

## Profiles

| Profile | Target Environment | Scope |
| :--- | :--- | :--- |
| `mobile` | Android / Termux / OpenCode / Antigravity | Core engineering workflows & lightweight UI skills |
| `desktop-linux` | Linux Mint / Windows 10 (Antigravity & OpenCode) | Everything in `mobile` + UI anti-slop audit, web design guidelines & lightweight `ffmpeg` skill |
| `cloud-lab` | GitHub Actions & Google Colab | Project-local (`.agents/skills/`) video, animation & rendering skills |

## Quick Start

### Option 1: Let your AI agent read `SETUP.md`
Point Antigravity, Gemini CLI, or OpenCode at [`SETUP.md`](./SETUP.md) and ask it to apply your target profile (`mobile`, `desktop-linux`, or `cloud-lab`).

### Option 2: Run the installer script
```bash
chmod +x install.sh
./install.sh --profile desktop-linux
```

Run `./install.sh --help` for interactive mode and `--dry-run` options.

## Repository Layout

```text
waqqad-agent-skills/
├── README.md              # Arabic overview and quick start
├── README.en.md           # English overview and quick start
├── SETUP.md               # Agent-readable profile manifest & installation rules
├── install.sh             # Interactive installer supporting --profile
└── custom-skills/         # Personal skills (e.g. maqama-video, Arabic RTL skills)
    └── .gitkeep
```
