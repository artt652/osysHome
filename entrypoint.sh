#!/bin/bash

# Если plugins пустая или не существует — копируем из образа
if [ -z "$(ls -A /app/plugins 2>/dev/null)" ]; then
    echo "First run: initializing plugins..."
    mkdir -p /app/plugins
    cp -r /app/plugins_default/. /app/plugins/
fi

# Если config.yaml не существует — копируем sample
if [ ! -f /app/config.yaml ]; then
    echo "First run: initializing config.yaml..."
    cp /app/sample_config.yaml /app/config.yaml
fi

exec python main.py
