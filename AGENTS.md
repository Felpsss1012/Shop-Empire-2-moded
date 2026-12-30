# Mod de Shop Empire 2 (uso pessoal)

Objetivo: deixar o jogo mais desafiador, maior e mais completo (estações, eventos etc.).
Responda em português.

## Estrutura
- original/game.swf : cópia intocada. NUNCA modifique.
- src/              : scripts exportados. Edite somente aqui.
- assets/           : sprites e imagens exportados (consulta e reuso).
- build/mod.swf     : resultado gerado.
- docs/             : MAPA.md (código), ROADMAP.md (ideias), SPRITES.md (pendências).

## Comandos
- `python ferramentas/swf.py exportar`  (uma vez; inicia também o git)
- `python ferramentas/swf.py compilar`

## Regras
1. Antes de mudar algo, leia docs/MAPA.md e o código envolvido. Não invente nomes de classes ou variáveis.
2. Uma funcionalidade por vez, pequena e testável. Apresente o plano e espere o "ok".
3. Prefira alterar classes existentes; criar classes novas pode falhar na importação do FFDec.
4. Depois de editar, compile. Se houver erro, corrija antes de continuar.
5. Você não vê o jogo rodando: diga ao usuário o que testar e espere o resultado.
6. Só faça commit depois que o usuário confirmar que funcionou.
7. Sprites: reutilize os existentes. Se faltar um, registre em docs/SPRITES.md
   (nome, tamanho, quadros, onde será usado, sprite provisório) e avise: "PRECISO DO SPRITE: ...".
8. Valores de balanceamento ficam juntos, num só lugar, quando possível.
9. Não quebre saves antigos: campos novos precisam de valor padrão ao carregar.
