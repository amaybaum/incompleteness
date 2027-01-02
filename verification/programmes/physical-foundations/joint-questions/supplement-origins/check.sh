#!/bin/sh
# optional argument: folder Q of used-up-by-measurement (original ledger program)
cd "$(dirname "$0")" && exec python3 -B supp.py "$@"
