#!/bin/bash

# Если /app пустая или только что примонтирована — копируем всё из образа
if [ -z "$(ls -A /app 2>/dev/null)" ]; then
    echo "First run: initializing /app..."
    cp -r /app_default/. /app/
fi

exec python main.py
