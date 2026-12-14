#!/usr/bin/env bash
set -euo pipefail
# Usage: ./bandit.sh <level>
if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <level>" >&2
  exit 1
fi
if [[ ! "$1" =~ ^[0-9]+$ ]] || [[ "$1" -lt 0 || "$1" -gt 12 ]]; then
  echo "Invalid level: $1" >&2
  exit 1
fi
user="bandit$1"
ssh "${user}@bandit.labs.overthewire.org" -p 2220
