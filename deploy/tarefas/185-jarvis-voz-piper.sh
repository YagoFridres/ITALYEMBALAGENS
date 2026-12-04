#!/usr/bin/env bash
# 04/12: voz do Jarvis gerada no próprio servidor (Piper TTS, código aberto, grátis) — voz masculina pt-BR "faber".
# Assim a voz funciona em qualquer celular, sem depender da voz instalada no aparelho.
set -u
D=/opt/pcp-pro/piper
mkdir -p "$D" "$D/cache"
cd "$D" || exit 1
echo "arquitetura: $(uname -m)"
ARQ=x86_64; [ "$(uname -m)" = "aarch64" ] && ARQ=aarch64
if [ ! -x "$D/piper/piper" ]; then
  curl -fsSL -o piper.tgz "https://github.com/rhasspy/piper/releases/download/2023.11.14-2/piper_linux_${ARQ}.tar.gz" && tar xzf piper.tgz && rm -f piper.tgz
fi
V=https://huggingface.co/rhasspy/piper-voices/resolve/v1.0.0/pt/pt_BR/faber/medium
[ -s pt_BR-faber-medium.onnx ] || curl -fsSL -o pt_BR-faber-medium.onnx "$V/pt_BR-faber-medium.onnx"
[ -s pt_BR-faber-medium.onnx.json ] || curl -fsSL -o pt_BR-faber-medium.onnx.json "$V/pt_BR-faber-medium.onnx.json"
ls -la "$D" "$D/piper" | head -30
command -v ffmpeg >/dev/null 2>&1 || (apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq ffmpeg >/dev/null 2>&1)
echo "ffmpeg: $(command -v ffmpeg || echo nao)"
T0=$(date +%s%N)
echo "Olá, eu sou o Jarvis. Em que posso te ajudar hoje?" | "$D/piper/piper" --model "$D/pt_BR-faber-medium.onnx" --output_file /tmp/jarvis-teste.wav 2>&1 | tail -3
T1=$(date +%s%N)
ls -la /tmp/jarvis-teste.wav && echo "tempo ms: $(( (T1-T0)/1000000 ))"
chown -R "$(stat -c %U /opt/pcp-pro/app)" "$D" 2>/dev/null || true
nproc; free -m | head -2
