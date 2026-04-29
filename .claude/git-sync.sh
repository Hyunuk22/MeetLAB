#!/bin/bash
cd /Volumes/SAMSUMG_128/withWook/MeetLAB

if ! git diff --quiet || ! git diff --cached --quiet || [ -n "$(git ls-files --others --exclude-standard)" ]; then
    git add -A
    git commit -m "Auto commit $(date '+%Y-%m-%d %H:%M')"
fi

git pull --rebase origin main
git push origin main
