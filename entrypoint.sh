#!/bin/bash

# Если /app пустая — копируем всё из образа
if [ -z "$(ls -A /app 2>/dev/null)" ]; then
    echo "First run: initializing /app..."
    cp -r /app_default/. /app/
fi

# config.yaml всегда проверяем отдельно
if [ ! -f /app/config.yaml ]; then
    echo "Creating config.yaml from sample..."
    cp /app_default/sample_config.yaml /app/config.yaml
fi

exec python main.py
