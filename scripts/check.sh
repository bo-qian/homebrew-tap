#!/bin/bash
set -euo pipefail
gh api --paginate --slurp 'repos/bo-qian/NetMaster/releases?per_page=100' | python3 scripts/update.py
ruby -c Casks/netmaster.rb
git hash-object Casks/netmaster.rb
