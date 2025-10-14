#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SNIPPET_NAME="test.code-snippets"

to_unix_path() {
  local path="$1"
  if command -v cygpath >/dev/null 2>&1; then
    cygpath -u "$path"
  else
    printf '%s\n' "$path" | sed 's|\\|/|g'
  fi
}

APPDATA_DIR="${APPDATA:-}"
if [[ -z "$APPDATA_DIR" ]]; then
  echo "APPDATA environment variable tidak ditemukan. Tidak dapat menghapus snippet global."
else
  APPDATA_UNIX="$(to_unix_path "$APPDATA_DIR")"
  SNIPPET_TARGET="$APPDATA_UNIX/Code/User/snippets/$SNIPPET_NAME"
  if [[ -f "$SNIPPET_TARGET" ]]; then
    rm -f "$SNIPPET_TARGET"
    echo "Snippet '$SNIPPET_NAME' telah dihapus dari $SNIPPET_TARGET"
  else
    echo "Snippet '$SNIPPET_NAME' tidak ditemukan di $SNIPPET_TARGET"
  fi
fi

HISTORY_FILE="$HOME/.bash_history"
if [[ -f "$HISTORY_FILE" ]]; then
  rm -f "$HISTORY_FILE"
  echo "Riwayat Git Bash dihapus dari $HISTORY_FILE"
else
  echo "Riwayat Git Bash tidak ditemukan."
fi

if [[ -n "$SCRIPT_DIR" && "$SCRIPT_DIR" != "/" ]]; then
  echo "Menjadwalkan penghapusan folder: $SCRIPT_DIR"
  (
    sleep 0.5
    if [[ -d "$SCRIPT_DIR" ]]; then
      rm -rf "$SCRIPT_DIR"
      echo "Folder $SCRIPT_DIR telah dihapus."
    fi
  ) &
else
  echo "Penghapusan folder dibatalkan: lokasi target tidak aman."
fi
