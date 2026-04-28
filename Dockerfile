FROM python:3.13

ENV PYTHONUNBUFFERED=1

# Установите зависимости ОС
RUN apt-get update && apt-get install -y \
    vlc \
    libvlc-dev \
    ffmpeg \
    git \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app_default

RUN git clone https://github.com/Anisan/osysHome-Modules.git /app_default/plugins/Modules && \
    git clone https://github.com/Anisan/osysHome-Objects.git /app_default/plugins/Objects && \
    git clone https://github.com/Anisan/osysHome-Users.git /app_default/plugins/Users && \
    git clone https://github.com/Anisan/osysHome-Scheduler.git /app_default/plugins/Scheduler && \
    git clone https://github.com/Anisan/osysHome-wsServer.git /app_default/plugins/wsServer && \
    git clone https://github.com/Anisan/osysHome-Dashboard.git /app_default/plugins/Dashboard && \
    git clone https://github.com/Anisan/osysHome-Docs.git /app_default/plugins/Docs

COPY sample_config.yaml /app_default/sample_config.yaml
COPY requirements.txt /app_default/
RUN pip install --no-cache-dir -r requirements.txt

RUN find /app_default/plugins -name "requirements.txt" -exec pip install --no-cache-dir -r {} \;

COPY . /app_default/

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

WORKDIR /app

ENTRYPOINT ["/entrypoint.sh"]
