#!/usr/bin/env bash
# 04/12: whisper com janela de áudio curta (--audio-ctx) para frases curtas: mais rápido e permite o modelo melhor
set -u
D=/opt/pcp-pro/whisper; B=$D/whisper.cpp/build/bin
PR="Jarvis, quero lançar uma OF. Faz um orçamento. Cliente Ripke, Cartoeste. Onda B, onda C."
for f in /tmp/jv-16k.wav /tmp/jv-16k2.wav; do
  dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$f"); ctx=$(python3 -c "import math;print(min(1500, int(math.ceil(float('$dur')*50))+64))")
  echo "arquivo $f dur=$dur ctx=$ctx"
  for mdl in base small; do
    T0=$(date +%s%N); "$B/whisper-cli" -m "$D/ggml-$mdl-q5_1.bin" -l pt -t "$(nproc)" -nt -np -bs 1 -bo 1 -fa -ac "$ctx" --prompt "$PR" -f "$f" 2>/dev/null; T1=$(date +%s%N)
    echo "== $mdl ac=$ctx: $(( (T1-T0)/1000000 )) ms"
  done
done
