#!/bin/bash
set -e

INPUT_FILE="$1"
LANGUAGE="${2:-es}"
MODEL="${3:-small}"

if [ -z "$INPUT_FILE" ]; then
    echo "Uso: docker run ... <archivo.mkv> [idioma] [modelo]"
    exit 1
fi

BASENAME=$(basename "$INPUT_FILE" .mkv)
WORKDIR="/videos"

echo "→ Extrayendo audio de $INPUT_FILE..."
ffmpeg -i "$WORKDIR/$INPUT_FILE" \
    -vn -acodec pcm_s16le -ar 16000 -ac 1 \
    "/tmp/${BASENAME}.wav" -y -loglevel error

echo "→ Transcribiendo con modelo '$MODEL' en idioma '$LANGUAGE'..."
whisper "/tmp/${BASENAME}.wav" \
    --model "$MODEL" \
    --language "$LANGUAGE" \
    --output_format all \
    --output_dir "/tmp"

# Renombrar añadiendo el código de idioma
for ext in srt ass vtt tsv txt; do
    if [ -f "/tmp/${BASENAME}.${ext}" ]; then
        mv "/tmp/${BASENAME}.${ext}" "$WORKDIR/${BASENAME}.${LANGUAGE}.${ext}"
    fi
done

echo "✓ Listo: $WORKDIR/${BASENAME}.${LANGUAGE}.srt"