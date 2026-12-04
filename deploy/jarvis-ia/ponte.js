// PONTE DA IA LOCAL DO JARVIS — roda no computador da empresa (o que tem placa de vídeo).
// 1) recebe as perguntas do ERP (só com a chave secreta), 2) repassa para o Ollama local,
// 3) abre um túnel gratuito da Cloudflare e avisa o ERP o endereço. Sem dependências: só Node 18+.
// Uso: node ponte.js   (a chave fica no arquivo chave.txt ao lado, criado pelo instalador)
const http = require('http');
const fs = require('fs');
const path = require('path');
const { spawn } = require('child_process');

const ERP = process.env.JARVIS_ERP_URL || 'https://teste.italyembalagens.com.br';
const OLLAMA = process.env.OLLAMA_URL || 'http://127.0.0.1:11434';
const PORTA = Number(process.env.JARVIS_PONTE_PORTA || 11500);
const MODELO = process.env.JARVIS_MODELO || 'qwen3:8b';
const CHAVE = (process.env.JARVIS_CHAVE || fs.readFileSync(path.join(__dirname, 'chave.txt'), 'utf8')).trim();
if (CHAVE.length < 24) { console.error('Chave muito curta. Rode o instalador de novo.'); process.exit(1); }
const log = (...a) => console.log(new Date().toLocaleString('pt-BR'), ...a);

// só deixa passar o que o Jarvis usa (nada de baixar/apagar modelos pela internet)
const PERMITIDO = /^\/v1\/(chat\/completions|models)$/;
const srv = http.createServer((req, res) => {
  const auth = String(req.headers.authorization || '');
  if (auth !== 'Bearer ' + CHAVE) { res.writeHead(401); return res.end('{"erro":"sem permissao"}'); }
  if (!PERMITIDO.test(req.url.split('?')[0])) { res.writeHead(404); return res.end('{}'); }
  const alvo = new URL(req.url, OLLAMA);
  const p = http.request(alvo, { method: req.method, headers: { 'content-type': 'application/json' } }, (r) => { res.writeHead(r.statusCode, { 'content-type': r.headers['content-type'] || 'application/json' }); r.pipe(res); });
  p.on('error', (e) => { res.writeHead(502); res.end(JSON.stringify({ erro: 'Ollama não respondeu: ' + e.message })); });
  req.pipe(p);
});
srv.listen(PORTA, '127.0.0.1', () => log('Ponte ouvindo em 127.0.0.1:' + PORTA));

async function avisarErp(url) {
  for (let i = 0; i < 20; i++) {
    try {
      const r = await fetch(ERP + '/api/jarvis/ponte', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ url, token: CHAVE, modelo: MODELO }) });
      if (r.ok) return log('✅ ERP avisado. Jarvis com IA local ligado em', url);
      log('ERP respondeu', r.status, '(confira se a chave foi colada no Jarvis › Conectar IA local)');
    } catch (e) { log('Falha ao avisar o ERP:', e.message); }
    await new Promise((ok) => setTimeout(ok, 15000));
  }
}
function tunel() {
  const cf = spawn(process.env.CLOUDFLARED || 'cloudflared', ['tunnel', '--no-autoupdate', '--url', 'http://127.0.0.1:' + PORTA]);
  let avisado = false;
  const ler = (b) => { const m = String(b).match(/https:\/\/[a-z0-9-]+\.trycloudflare\.com/); if (m && !avisado) { avisado = true; log('Túnel aberto:', m[0]); avisarErp(m[0]); } };
  cf.stdout.on('data', ler); cf.stderr.on('data', ler);
  cf.on('error', (e) => { log('cloudflared não encontrado/erro:', e.message, '— tento de novo em 30 s'); setTimeout(tunel, 30000); });
  cf.on('exit', (c) => { log('Túnel caiu (' + c + '). Reabrindo em 10 s…'); setTimeout(tunel, 10000); });
}
tunel();
