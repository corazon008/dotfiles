#!/bin/bash

PROJECT=~/.config/eww/scripts
SCRIPT=$PROJECT/nextcloud_tasks.py

while true; do
    uv run --project "$PROJECT" "$SCRIPT" \
    > ~/.cache/eww_tasks_todos.json

    uv run --project "$PROJECT" "$SCRIPT" --cours \
    > ~/.cache/eww_tasks_cours.json

    sleep 60
done
