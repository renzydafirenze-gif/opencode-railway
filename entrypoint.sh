#!/usr/bin/env bash
set -e

export GIT_TERMINAL_PROMPT=0

mkdir -p /workspace
cd /workspace

# Identitas default supaya commit dari dalam container bisa jalan.
git config --global user.email "opencode@railway.local"
git config --global user.name "OpenCode"
# Volume Railway dimiliki root; tandai workspace sebagai aman untuk git.
git config --global --add safe.directory '*'

# Clone repo project (opsional, hanya jika REPO_URL diisi dan target masih kosong).
if [ -n "${REPO_URL:-}" ]; then
  repo_name="$(basename "${REPO_URL%.git}")"
  target="/workspace/${repo_name}"
  if [ ! -d "${target}" ] || [ -z "$(ls -A "${target}" 2>/dev/null)" ]; then
    clone_url="${REPO_URL}"
    # Repo GitHub private: sisipkan token ke URL clone (jangan pernah mencetak URL ini).
    if [ -n "${GITHUB_TOKEN:-}" ]; then
      case "${REPO_URL}" in
        https://github.com/*)
          clone_url="https://x-access-token:${GITHUB_TOKEN}@github.com/${REPO_URL#https://github.com/}"
          ;;
      esac
    fi
    echo "Cloning repo project ke ${target} ..."
    git clone "${clone_url}" "${target}"
  else
    echo "Folder ${target} sudah ada, clone dilewati."
  fi
fi

# OPENCODE_SERVER_PASSWORD dibaca langsung oleh OpenCode dari environment.
exec opencode serve --hostname 0.0.0.0 --port "${PORT:-4096}"
