FROM python:3.7-slim-bullseye

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        cmake \
        libgl1 \
        libglib2.0-0 \
        libopenmpi-dev \
        openmpi-bin \
        zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Some training flows expect these output folders to exist.
RUN mkdir -p results trained_models

RUN chmod +x /app/scripts/container-entrypoint.sh

ENTRYPOINT ["/app/scripts/container-entrypoint.sh"]
