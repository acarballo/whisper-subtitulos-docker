FROM nvidia/cuda:11.8.0-cudnn8-runtime-ubuntu22.04

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    git \
    && rm -rf /var/lib/apt/lists/*

# Primero PyTorch con CUDA (índice propio de PyTorch)
RUN pip3 install --no-cache-dir torch torchvision torchaudio \
    --index-url https://download.pytorch.org/whl/cu118

# Luego Whisper desde PyPI normal (índice por defecto)
RUN pip3 install --no-cache-dir openai-whisper

WORKDIR /app
COPY subtitular.sh /app/subtitular.sh
RUN chmod +x /app/subtitular.sh

ENTRYPOINT ["/app/subtitular.sh"]