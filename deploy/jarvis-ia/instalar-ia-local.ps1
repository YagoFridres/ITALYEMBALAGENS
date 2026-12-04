# INSTALADOR DA IA LOCAL DO JARVIS (Windows 10/11) — tudo gratuito e de código aberto.
# Rode no PowerShell como administrador:  powershell -ExecutionPolicy Bypass -File instalar-ia-local.ps1
# Instala: Ollama (roda o modelo), cloudflared (túnel gratuito), Node.js LTS (a ponte), baixa o modelo e
# deixa a ponte iniciando sozinha quando o Windows liga.
$ErrorActionPreference = 'Stop'
$modelo = if ($env:JARVIS_MODELO) { $env:JARVIS_MODELO } else { 'qwen3:8b' }
$pasta = Join-Path $env:ProgramData 'JarvisIA'
New-Item -ItemType Directory -Force -Path $pasta | Out-Null
Copy-Item -Force (Join-Path $PSScriptRoot 'ponte.js') $pasta

Write-Host '1/5 Instalando Ollama, cloudflared e Node.js (winget)...'
winget install -e --id Ollama.Ollama --accept-source-agreements --accept-package-agreements --silent
winget install -e --id Cloudflare.cloudflared --accept-source-agreements --accept-package-agreements --silent
winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements --silent
$env:Path = [System.Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [System.Environment]::GetEnvironmentVariable('Path', 'User')

Write-Host "2/5 Baixando o modelo $modelo (alguns GB, só na primeira vez)..."
ollama pull $modelo

Write-Host '3/5 Gerando a chave secreta da ponte...'
$arq = Join-Path $pasta 'chave.txt'
if (-not (Test-Path $arq)) {
  $b = New-Object byte[] 32; [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b)
  ([Convert]::ToBase64String($b) -replace '[+/=]', '') | Set-Content -NoNewline $arq
}
icacls $arq /inheritance:r /grant:r "*S-1-5-32-544:F" "*S-1-5-18:F" "${env:USERNAME}:R" | Out-Null

Write-Host '4/5 Deixando a ponte ligar sozinha com o Windows...'
$node = (Get-Command node).Source
$acao = New-ScheduledTaskAction -Execute $node -Argument "`"$pasta\ponte.js`"" -WorkingDirectory $pasta
$gat = New-ScheduledTaskTrigger -AtLogOn
$cfg = New-ScheduledTaskSettingsSet -RestartCount 999 -RestartInterval (New-TimeSpan -Minutes 1) -ExecutionTimeLimit (New-TimeSpan -Days 3650)
[Environment]::SetEnvironmentVariable('JARVIS_MODELO', $modelo, 'User')
Register-ScheduledTask -Force -TaskName 'Jarvis IA local' -Action $acao -Trigger $gat -Settings $cfg | Out-Null
Start-ScheduledTask -TaskName 'Jarvis IA local'

Write-Host ''
Write-Host '5/5 PRONTO. Falta só um passo no ERP (uma vez):'
Write-Host '   Abra o Jarvis > "Conectar IA local" e cole esta chave:'
Write-Host ''
Get-Content $arq
Write-Host ''
Write-Host 'Deixe este computador ligado (pode bloquear a tela). Se reiniciar, a ponte volta sozinha.'
