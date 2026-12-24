#!/usr/bin/env bash
# Copies the code, and whatever steps 1 to 4 of make.sh have already made in build/, to /content/squirrel on a Colab session.  usage: push.sh SESSION
set -euo pipefail
cd "$(dirname "$0")/.."; S=$1; . colab/ssh.sh
rsync -a --exclude __pycache__ --include='/src/***' --include='/colab/***' --include=/make.sh --include=/build/ --include='/build/tex/***' --include='/build/geo/***' --include='/build/*.npz' --include=/build/sunmap.exr --exclude='*' -e "$SSH" ./ "root@$S:/content/squirrel/"
remote 'du -sh /content/squirrel'
