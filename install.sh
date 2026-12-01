#!/usr/bin/env bash
set -euo pipefail

PROFILE=""
DRY_RUN=0
ASSUME_YES=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--profile mobile|desktop-linux|cloud-lab] [--dry-run] [-y|--yes] [-h|--help]

Install curated Agent Skills for the selected environment profile.

Options:
  --profile <name>   Profile to install: mobile, desktop-linux, or cloud-lab
  --dry-run          Print commands without executing them
  -y, --yes          Skip interactive confirmation prompts
  -h, --help         Show this help message
EOF
}

log() {
  printf '[skills-hub] %s\n' "$*"
}

warn() {
  printf '[skills-hub] WARNING: %s\n' "$*" >&2
}

err() {
  printf '[skills-hub] ERROR: %s\n' "$*" >&2
}

confirm() {
  local prompt="$1"
  if [ "$ASSUME_YES" -eq 1 ]; then
    return 0
  fi
  printf '%s [y/N]: ' "$prompt"
  local reply=""
  read -r reply || true
  case "$reply" in
    y|Y|yes|YES) return 0 ;;
    *) return 1 ;;
  esac
}

run_cmd() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '  [dry-run] %s\n' "$*"
  else
    log "Running: $*"
    "$@"
  fi
}

require_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    err "Required command '$cmd' is not installed or not in PATH."
    return 1
  fi
}

install_mobile() {
  log "Applying profile: mobile (Android / Termux / OpenCode / Antigravity)"
  require_cmd node
  require_cmd npx

  if command -v agy >/dev/null 2>&1; then
    run_cmd agy plugin install https://github.com/obra/superpowers
  else
    warn "'agy' CLI not found in PATH. Install obra/superpowers via the Antigravity Marketplace or after installing the agy CLI."
  fi

  run_cmd npx skills add addyosmani/agent-skills \
    --skill spec-driven-development test-driven-development debugging-and-error-recovery

  if confirm "Install anthropics/skills (frontend-design)? (Alternative: nutlope/hallmark)"; then
    run_cmd npx skills add anthropics/skills --skill frontend-design
  else
    log "Skipped frontend-design. You can install nutlope/hallmark with: npx skills add nutlope/hallmark"
  fi

  log "Note: google-gemini/gemini-skills is bundled in Antigravity (Build with Google Plugins)."
}

install_desktop_linux() {
  log "Applying profile: desktop-linux (Linux Mint / Windows 10 — Antigravity & OpenCode)"
  install_mobile

  run_cmd npx impeccable install
  run_cmd npx skills add vercel-labs/agent-skills --skill web-design-guidelines
  run_cmd npx skills add kajisho5/ffmpeg-skill

  if ! command -v ffmpeg >/dev/null 2>&1; then
    warn "'ffmpeg' is not installed locally. Install it when ready (e.g. 'sudo apt update && sudo apt install -y ffmpeg')."
  fi
}

install_cloud_lab() {
  log "Applying profile: cloud-lab (Project-local .agents/skills/ for GitHub Actions & Google Colab)"
  require_cmd node
  require_cmd npx

  if [ -r /proc/meminfo ]; then
    local mem_kb
    mem_kb="$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null || echo 0)"
    if [ "${mem_kb:-0}" -gt 0 ] && [ "$mem_kb" -lt 6291456 ]; then
      warn "Detected less than 6 GB RAM. The cloud-lab profile is meant for GitHub Actions (ghcr.io) or Google Colab, not local 4 GB RAM machines."
      if ! confirm "Continue installing cloud-lab skills into the current directory anyway?"; then
        log "Aborted cloud-lab installation."
        exit 0
      fi
    fi
  fi

  run_cmd npx skills add remotion-dev/skills
  run_cmd npx skills add adithya-s-k/manim_skill
  run_cmd npx skills add kajisho5/remotion-ffmpeg-skill
  run_cmd npx skills add n0an/ffmpeg-skill
}

while [ $# -gt 0 ]; do
  case "$1" in
    --profile)
      if [ $# -lt 2 ]; then
        err "--profile requires a value (mobile|desktop-linux|cloud-lab)"
        exit 1
      fi
      PROFILE="$2"
      shift 2
      ;;
    --profile=*)
      PROFILE="${1#*=}"
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -y|--yes)
      ASSUME_YES=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      err "Unknown option: $1"
      usage
      exit 1
      ;;
  esac
done

if [ -z "$PROFILE" ]; then
  cat <<'EOF'
Select a skill profile to install:
  1) mobile         - Android / Termux / OpenCode / Antigravity
  2) desktop-linux  - Linux Mint / Windows 10 (Antigravity & OpenCode)
  3) cloud-lab      - Project-local (.agents/skills/) for GitHub Actions & Google Colab
EOF
  printf 'Enter choice [1-3]: '
  read -r choice || true
  case "$choice" in
    1|mobile) PROFILE="mobile" ;;
    2|desktop-linux) PROFILE="desktop-linux" ;;
    3|cloud-lab) PROFILE="cloud-lab" ;;
    *)
      err "Invalid selection."
      exit 1
      ;;
  esac
fi

case "$PROFILE" in
  mobile) install_mobile ;;
  desktop-linux) install_desktop_linux ;;
  cloud-lab) install_cloud_lab ;;
  *)
    err "Invalid profile '$PROFILE'. Expected one of: mobile, desktop-linux, cloud-lab."
    exit 1
    ;;
esac

log "Done."
