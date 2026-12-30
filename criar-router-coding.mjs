#!/usr/bin/env node
// Cria/atualiza no FreeLLMAPI a cadeia "coding" (modelo: auto:coding),
// só com modelos bons de programação dos provedores que têm chave na sua instalação.
// Uso: node criar-router-coding.mjs [--simular]
const BASE = (process.env.FREELLMAPI_URL || 'http://127.0.0.1:31415').replace(/\/(v1)?\/?$/, '');
const NOME = 'coding';
const CONTEXTO_MINIMO = 60000; // agente de código precisa de janela grande
const SIMULAR = process.argv.includes('--simular');

// Ordem = prioridade. Edite à vontade.
const RANKING = [
  /^deepseek-v4\.1-flash/, /^minimax-m3\.1/, /^glm-5\.3/, /^gemini-3\.8-flash$/,
  /^mistral-large-4/, /^qwen-?3\.8-flash/, /^step-5/, /^nemotron-3-ultra/,
  /^qwen-?3\.5-397b/, /^gemini-3\.7-flash$/, /^qwen-?3\.8-27b/, /^gemini-3\.6-flash$/,
  /^codestral(-2508|-latest)?$/, /^mistral-code(-latest)?$/, /^command-a-reasoning/,
  /^gpt-oss-120b/, /^north-mini-code/, /^gemini-3\.5-flash$/, /^laguna/, /^qwen-?3\.6-(27b|35b)/,
];
const PROIBIDO = /uncensored|heretic|abliterat|guard|safeguard|distill|-rp\b|lite|fim/;

const normalizar = (id) =>
  id.toLowerCase().split('/').pop().replace(/:free$/, '').replace(/_/g, '-');

let token = process.env.FREELLMAPI_TOKEN;
async function api(caminho, opcoes = {}) {
  const r = await fetch(BASE + caminho, {
    ...opcoes,
    headers: { 'Content-Type': 'application/json', ...(token && { Authorization: `Bearer ${token}` }) },
  });
  const corpo = await r.json().catch(() => ({}));
  if (!r.ok) throw new Error(`${caminho} -> HTTP ${r.status}: ${corpo.error?.message ?? 'sem detalhe'}`);
  return corpo;
}
const enviar = (metodo, caminho, dados) => api(caminho, { method: metodo, body: JSON.stringify(dados) });

async function entrar() {
  if (token) return;
  const { FREELLMAPI_EMAIL: email, FREELLMAPI_PASSWORD: password } = process.env;
  token = (email && password)
    ? (await enviar('POST', '/api/auth/login', { email, password })).token
    : (await enviar('POST', '/api/auth/desktop-session', {})).token; // app desktop: sem senha
}

async function main() {
  await entrar();
  const modelos = await api('/api/models');
  const escolhidos = modelos
    .map((m) => ({ ...m, nome: normalizar(m.modelId) }))
    .map((m) => ({ ...m, posicao: RANKING.findIndex((re) => re.test(m.nome)) }))
    .filter((m) => m.posicao >= 0 && !PROIBIDO.test(m.nome))
    .filter((m) => m.enabled && m.keyCount > 0 && m.supportsTools)
    .filter((m) => !m.contextWindow || m.contextWindow >= CONTEXTO_MINIMO)
    .sort((a, b) => a.posicao - b.posicao || a.intelligenceRank - b.intelligenceRank || a.speedRank - b.speedRank);

  if (!escolhidos.length) throw new Error('Nenhum modelo de programação com chave ativa. Confira a página Keys.');

  console.table(escolhidos.map((m, i) => ({
    ordem: i + 1, provedor: m.platform, modelo: m.modelId, contexto: m.contextWindow ?? '?',
  })));
  if (SIMULAR) return console.log('Simulação: nada foi alterado.');

  let perfil = (await api('/api/profiles')).find((p) => p.name.toLowerCase() === NOME);
  perfil ??= await enviar('POST', '/api/profiles', { name: NOME, emoji: '💻', empty: true });
  await enviar('PUT', `/api/profiles/${perfil.id}/reorder`,
    escolhidos.map((m, i) => ({ modelDbId: m.id, priority: i + 1, enabled: true })));
  await enviar('PUT', `/api/profiles/${perfil.id}`,
    { routing_strategy: 'priority', auto_include_new_models: false });

  console.log(`\nPronto: cadeia "${NOME}" com ${escolhidos.length} modelos. Use o modelo auto:${NOME}.`);
}

main().catch((e) => {
  console.error('Erro:', e.cause?.code === 'ECONNREFUSED' ? `FreeLLMAPI não respondeu em ${BASE}. Abra o app.` : e.message);
  process.exit(1);
});
