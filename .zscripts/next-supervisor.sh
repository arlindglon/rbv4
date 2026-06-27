#!/bin/bash
# ============================================================
#  Next.js Dev Server Supervisor — auto-restart on crash
# ============================================================
# Keeps `next dev` alive even if the spawning shell exits.
# Runs as a child of PID 1 (init) via setsid+nohup.
# ============================================================
cd /home/z/my-project

while true; do
    echo "[$(date)] Starting Next.js dev server..."
    node node_modules/.bin/next dev -p 3000 >> dev.log 2>&1
    EXIT_CODE=$?
    echo "[$(date)] Next.js dev server exited with code $EXIT_CODE, restarting in 3s..."
    sleep 3
done
