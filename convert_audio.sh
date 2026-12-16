#!/bin/sh
# Converte uma gravação de voz para PCM 8-bit 8 kHz (PCMPlay da MSXgl)
# Uso: ./convert_audio.sh [entrada] [nome_tabela] [saida_sem_extensao]
IN=${1:-desafio.m4a}
TABLE=${2:-g_Desafio}
OUT=${3:-content/pcm/desafio_8k}
mkdir -p content/pcm

# 1) limpeza: passa-faixa de voz, redução de ruído, corte de silêncio no início/fim
# 2) tratamento "forte": compressão dupla + limitador (voz alta e cheia para o PSG)
FILTER="highpass=f=200,lowpass=f=3600,afftdn=nr=30:nf=-38:tn=1,silenceremove=start_periods=1:start_threshold=-40dB:start_silence=0.03,areverse,silenceremove=start_periods=1:start_threshold=-40dB:start_silence=0.05,areverse,acompressor=threshold=-36dB:ratio=20:attack=1:release=40:makeup=12,acompressor=threshold=-12dB:ratio=10:attack=0.5:release=20:makeup=4,alimiter=limit=0.8:attack=0.5:release=10:level=false"

ffmpeg -v error -y -i "$IN" -af "$FILTER" -ac 1 -ar 22050 -f wav tmp_proc.wav
# Normaliza o pico para ~0 dB antes de reduzir para 8 kHz / 8 bits
PEAK=$(ffmpeg -hide_banner -i tmp_proc.wav -af volumedetect -f null - 2>&1 | sed -n 's/.*max_volume: \(-\?[0-9.]*\) dB/\1/p')
GAIN=$(awk "BEGIN{print -($PEAK)-0.3}")
ffmpeg -v error -y -i tmp_proc.wav -af "volume=${GAIN}dB,alimiter=limit=0.98:level=false" -ac 1 -ar 8000 -f u8 "$OUT.pcm"
ffmpeg -v error -y -f u8 -ar 8000 -ac 1 -i "$OUT.pcm" preview_8k.wav   # para ouvir no PC
rm -f tmp_proc.wav

../../tools/MSXtk/bin/MSXbin.exe "$OUT.pcm" -o "$OUT.h" -t "$TABLE" -nodate >/dev/null
echo "Gerado $OUT.h ($(wc -c < "$OUT.pcm") bytes)"
