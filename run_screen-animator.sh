#!/usr/bin/env bash
# === USER INPUTS ===
LOG=.screen_animator.log
SCRIPT_BIN=.venv/bin/screen-animator
# ===================

echo "=======================" | tee -a $LOG
echo "=== SCREEN-ANIMATOR ===" | tee -a $LOG
echo "=======================" | tee -a $LOG

echo "Starting script" | tee -a $LOG
$SCRIPT_BIN "$@" &
pid=$!
echo $pid > .pid
echo "Running under process $pid" | tee -a $LOG
echo -e "Use $PWD/stop_screen-animator.sh to terminate\n" | tee -a $LOG

exit 0
