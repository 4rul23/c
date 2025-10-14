#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ -n "$1" ]]; then
  POWERSHELL_EXE="$1"
  shift
else
  if command -v pwsh >/dev/null 2>&1; then
    POWERSHELL_EXE="pwsh"
  elif command -v powershell >/dev/null 2>&1; then
    POWERSHELL_EXE="powershell"
  elif command -v powershell.exe >/dev/null 2>&1; then
    POWERSHELL_EXE="powershell.exe"
  else
    echo "PowerShell tidak ditemukan. Install PowerShell atau jalankan skrip ini dari PowerShell."
    exit 1
  fi
fi

"$POWERSHELL_EXE" -NoLogo -ExecutionPolicy Bypass -File "$SCRIPT_DIR/install-snippet.ps1" "$@"
