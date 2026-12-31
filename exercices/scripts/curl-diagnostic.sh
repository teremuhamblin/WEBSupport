#!/usr/bin/env bash
set -euo pipefail
curl -I "${1:-https://example.com}"
