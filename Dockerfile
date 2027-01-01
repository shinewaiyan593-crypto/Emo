FROM python:3.10-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    git \
    ffmpeg \
    libopus0 \
    libopus-dev \
    && rm -rf /var/lib/apt/lists/*

ENV REPO_HOST=github.com
ENV REPO_PATH=xinnan-tech/xiaozhi-esp32-server.git
RUN git clone https://${REPO_HOST}/${REPO_PATH} .

WORKDIR /app/main/xiaozhi-server

RUN pip install --no-cache-dir -r requirements.txt

RUN mkdir -p data
COPY config.yaml data/.config.yaml

EXPOSE 8000

CMD ["python", "app.py"]
