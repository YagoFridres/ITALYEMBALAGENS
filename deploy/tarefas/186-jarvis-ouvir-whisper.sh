#!/usr/bin/env bash
# 04/12: o Jarvis ouvir em QUALQUER aparelho (iPhone/app instalado pelo Safari não tem reconhecimento de voz):
# o áudio é transcrito no próprio servidor com o whisper.cpp (código aberto, grátis, sem API).
set -u
D=/opt/pcp-pro/whisper
mkdir -p "$D" && cd "$D" || exit 1
command -v cmake >/dev/null 2>&1 && command -v g++ >/dev/null 2>&1 || (apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq build-essential cmake git >/dev/null 2>&1)
if [ ! -x "$D/whisper.cpp/build/bin/whisper-cli" ]; then
  rm -rf whisper.cpp
  git clone -q --depth 1 --branch v1.7.4 https://github.com/ggerganov/whisper.cpp.git || git clone -q --depth 1 https://github.com/ggerganov/whisper.cpp.git
  cd whisper.cpp && cmake -B build -DCMAKE_BUILD_TYPE=Release -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_EXAMPLES=ON >/dev/null && cmake --build build -j"$(nproc)" --config Release 2>&1 | tail -3
  cd "$D"
fi
ls -la "$D/whisper.cpp/build/bin/" 2>/dev/null | head
M=https://huggingface.co/ggerganov/whisper.cpp/resolve/main
[ -s ggml-base-q5_1.bin ] || curl -fsSL -o ggml-base-q5_1.bin "$M/ggml-base-q5_1.bin"
[ -s ggml-small-q5_1.bin ] || curl -fsSL -o ggml-small-q5_1.bin "$M/ggml-small-q5_1.bin"
ls -la "$D"/*.bin
# teste: a voz do Jarvis (Piper) falando uma frase → transcrição
P=/opt/pcp-pro/piper
echo "Quero lançar uma OF de mil caixas para a Cartoeste, onda B, entrega na sexta-feira." | "$P/piper/piper" --model "$P/pt_BR-faber-medium.onnx" --output_file /tmp/jv-in.wav >/dev/null 2>&1
ffmpeg -y -loglevel error -i /tmp/jv-in.wav -ar 16000 -ac 1 -c:a pcm_s16le /tmp/jv-16k.wav
for mdl in base small; do
  T0=$(date +%s%N)
  "$D/whisper.cpp/build/bin/whisper-cli" -m "$D/ggml-$mdl-q5_1.bin" -l pt -t "$(nproc)" -nt -np -f /tmp/jv-16k.wav 2>/dev/null
  T1=$(date +%s%N); echo "modelo $mdl: $(( (T1-T0)/1000000 )) ms"
done
chown -R "$(stat -c %U /opt/pcp-pro/app)" "$D" 2>/dev/null || true
