
FROM python:3.12-slim

RUN apt-get update && apt-get install -y \
    unzip ffmpeg ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY vidown_mobile_pwa.zip /tmp/project.zip

RUN unzip /tmp/project.zip -d /tmp/project \
    && cp -a /tmp/project/vidown/. /app/ \
    && pip install --no-cache-dir -r requirements.txt

ENV PORT=8000

EXPOSE 8000

CMD ["sh", "-c", "uvicorn app:app --host 0.0.0.0 --port ${PORT}"]
