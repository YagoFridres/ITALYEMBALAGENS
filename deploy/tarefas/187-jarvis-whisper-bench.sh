#!/usr/bin/env bash
# 04/12: mede a velocidade do whisper (greedy e servidor residente) para o Jarvis responder rápido
set -u
D=/opt/pcp-pro/whisper; B=$D/whisper.cpp/build/bin
P=/opt/pcp-pro/piper
echo "Faz um orçamento para a Cartoeste de mil caixas trezentos por duzentos por cento e cinquenta, onda B." | "$P/piper/piper" --model "$P/pt_BR-faber-medium.onnx" --output_file /tmp/jv-in2.wav >/dev/null 2>&1
ffmpeg -y -loglevel error -i /tmp/jv-in2.wav -ar 16000 -ac 1 -c:a pcm_s16le /tmp/jv-16k2.wav
PR="Jarvis, OF, orçamento, Cartoeste, Oestepack, Italy, onda B, onda C, caixas, chapa"
for mdl in base small; do for op in "-bs 1 -bo 1" "-bs 1 -bo 1 -fa"; do
  T0=$(date +%s%N); "$B/whisper-cli" -m "$D/ggml-$mdl-q5_1.bin" -l pt -t "$(nproc)" -nt -np $op --prompt "$PR" -f /tmp/jv-16k2.wav 2>/dev/null; T1=$(date +%s%N)
  echo "== $mdl [$op]: $(( (T1-T0)/1000000 )) ms"
done; done
# servidor residente (modelo carregado uma vez)
"$B/whisper-server" -m "$D/ggml-small-q5_1.bin" -l pt -t "$(nproc)" --host 127.0.0.1 --port 8179 -bs 1 -bo 1 >/tmp/ws.log 2>&1 &
WP=$!; sleep 6
for k in 1 2; do T0=$(date +%s%N); curl -s 127.0.0.1:8179/inference -F file=@/tmp/jv-16k2.wav -F response_format=text -F prompt="$PR"; T1=$(date +%s%N); echo "== server small run$k: $(( (T1-T0)/1000000 )) ms"; done
kill $WP 2>/dev/null
"$B/whisper-server" --help 2>&1 | grep -iE "prompt|beam|best|flash|port|host" | head -15
