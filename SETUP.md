# Agent Skills Setup Manifest

> **For AI Coding Agents (Antigravity, Gemini CLI, OpenCode):**
> Read the constraints below, identify the target profile requested by the user, check prerequisites, and run only the commands for that profile. Never copy third-party `SKILL.md` files into this repository.

## Global Rules & Constraints

1. **Keep local installs lightweight.** Do **not** install heavy rendering engines locally (no Remotion, no headless Chromium, no Manim, no TeXLive) on local 4 GB RAM machines.
2. **Ask before privileged or destructive actions.** Always ask the user for confirmation before running `sudo apt` or overwriting any existing installed skills.
3. **Install selectively.** Use explicit `--skill` flags where listed instead of bulk-installing entire repositories.
4. **Personal skills** belong in `custom-skills/` (for example, `maqama-video` and future Arabic RTL localization skills).

---

## Profile 1: `mobile`
**Target:** Android / Termux / OpenCode / Antigravity

### Commands
- **Engineering discipline & workflows** (choose one or both):
  ```bash
  agy plugin install https://github.com/obra/superpowers
  ```
  and/or:
  ```bash
  npx skills add addyosmani/agent-skills --skill spec-driven-development test-driven-development debugging-and-error-recovery
  ```
- **Frontend & UI design** (choose one):
  ```bash
  npx skills add anthropics/skills --skill frontend-design
  ```
  or:
  ```bash
  npx skills add nutlope/hallmark
  ```

### Notes
- `google-gemini/gemini-skills` is already bundled in Antigravity (**Build with Google Plugins**); no separate install is required there.
- If `agy` CLI is unavailable in Antigravity IDE, install `obra/superpowers` from the Antigravity Agent Marketplace (`Superpowers`).

---

## Profile 2: `desktop-linux`
**Target:** Linux Mint / Windows 10 — Antigravity & OpenCode

Includes **everything in `mobile`**, plus:

### Prerequisites
- `node`, `npx`, `git`, `agy` (or Antigravity Marketplace), and lightweight system `ffmpeg`.
- If `ffmpeg` is missing on Debian/Ubuntu/Linux Mint, ask the user before running:
  ```bash
  sudo apt update && sudo apt install -y ffmpeg
  ```

### Additional Commands
- **Deterministic 62-rule anti-slop detector & UI audit (`pbakaus/impeccable`):**
  ```bash
  npx impeccable install
  ```
- **Web design guidelines (`vercel-labs/agent-skills`):**
  ```bash
  npx skills add vercel-labs/agent-skills --skill web-design-guidelines
  ```
- **Lightweight FFmpeg workflows (`kajisho5/ffmpeg-skill`, paired with system `ffmpeg`):**
  ```bash
  npx skills add kajisho5/ffmpeg-skill
  ```

---

## Profile 3: `cloud-lab`
**Target:** Project-local `.agents/skills/` for GitHub Actions & Google Colab

> **CRITICAL RULE:** Never install Remotion, Manim, headless Chromium, or LaTeX/TeXLive dependencies on local 4 GB RAM machines. Always run `cloud-lab` workloads via **GitHub Actions** (`ghcr.io` container) or **Google Colab + Google Drive**.

### Commands (run inside the target cloud/project workspace)
```bash
npx skills add remotion-dev/skills
npx skills add adithya-s-k/manim_skill
npx skills add kajisho5/remotion-ffmpeg-skill
npx skills add n0an/ffmpeg-skill
```
