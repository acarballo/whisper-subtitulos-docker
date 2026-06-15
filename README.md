# 🎬 Whisper Subtítulos Docker

Genera subtítulos automáticamente para películas MKV usando OpenAI Whisper con soporte GPU.

## Requisitos

- Docker Desktop
- GPU NVIDIA + NVIDIA Container Toolkit (opcional pero recomendado)

## Construcción

```bash
docker build -t whisper-subtitulos .
```

## Uso

```bash
docker run --rm --gpus all \
    -v "D:\Peliculas:/videos" \
    whisper-subtitulos "pelicula.mkv" en medium
```

## Parámetros

| Parámetro | Descripción | Valores |
|-----------|-------------|---------|
| Archivo | Nombre del MKV | `pelicula.mkv` |
| Idioma | Código de idioma | `en`, `es`, `fr`... |
| Modelo | Tamaño del modelo | `tiny`, `base`, `small`, `medium`, `large` |

## Resultado

Los subtítulos se guardan junto al vídeo con el código de idioma:
- `pelicula.en.srt`
- `pelicula.es.srt`