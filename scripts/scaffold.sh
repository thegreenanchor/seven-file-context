#!/usr/bin/env bash
set -euo pipefail

OWNER_REPO="${SEVEN_FILE_CONTEXT_REPO:-thegreenanchor/seven-file-context}"
BRANCH="${SEVEN_FILE_CONTEXT_BRANCH:-main}"
TARGET_DIR="${1:-.}"

echo "Scaffolding Seven-File Context into: ${TARGET_DIR}"
mkdir -p "$TARGET_DIR"

tmpdir="$(mktemp -d)"
cleanup() { rm -rf "$tmpdir"; }
trap cleanup EXIT

archive_url="https://github.com/${OWNER_REPO}/archive/refs/heads/${BRANCH}.tar.gz"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$archive_url" -o "$tmpdir/repo.tar.gz"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$tmpdir/repo.tar.gz" "$archive_url"
else
  echo "Error: curl or wget is required." >&2
  exit 1
fi

tar -xzf "$tmpdir/repo.tar.gz" -C "$tmpdir"
repo_dir="$(find "$tmpdir" -maxdepth 1 -type d -name 'seven-file-context-*' | head -n 1)"

if [ -z "$repo_dir" ]; then
  echo "Error: could not locate extracted repo." >&2
  exit 1
fi

cp -R "$repo_dir/template/." "$TARGET_DIR/"

echo "Done. Next: edit context/*.md for your project."
