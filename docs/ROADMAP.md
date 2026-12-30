# Roadmap de modificações – Shop Empire 2

Este documento é só planejamento: **nada aqui foi implementado ainda**. A ordem segue as fases e a numeração pedidas (9.7, 9.1, 9.2, 9.10, 9.9, 9.5, 9.4, 9.6, 9.12, 9.11).

Regras de execução que valem para todos os itens:

- Um item por vez, uma etapa por vez. Só avançar quando o usuário confirmar que a etapa anterior funcionou.
- Cada etapa precisa compilar com o FFDec e não pode quebrar saves antigos: campos novos em `MainProgram.saveGame`/`loadGame` e nas funções `save*`/`load*` precisam de valor padrão ao carregar.
- Reutilizar sprites e classes existentes. Quando faltar sprite, anotar em `docs/SPRITES.md` (nome, tamanho, quadros, uso, provisório) e avisar **PRECISO DO SPRITE**.
- Valores de balanceamento ficam juntos, de preferência em `src/scripts/Instance/constant/DefaultSetting.as` ou numa lista `*List.as` existente.
- Se algo for inviável ou exigir classe nova, avisar antes de começar e propor uma versão mais simples.
- Entrega: quando o sistema de mods estiver pronto, cada etapa será entregue como mod em `mods/` (arquivos `.patch`). Se não der para fazer só com patch/classes existentes, aviso antes.

---

## FASE 1 – Base

### 9.7 – Horário das 08h às 22h (pouco movimento na abertura/fechamento, pico à tarde)

**O que já existe no jogo**

- Relógio em `Gameplay.UpdateGameTime` (`src/scripts/Instance/Gameplay.as`, ~1076): `ctr += _gameSpeed`, avança 1 minuto a cada 9 unidades; hora vai de 0 a 23. O dia começa às 09:00 (`MainGameplay` construtor, `gameHour = 9`, e `Gameplay` linha ~284).
- Chegada de visitantes na mesma função: faixas 10–12 `(1,1)`, 12–15 `(3,2)`, 15–18 `(2,3)`, 18–21 `(4,2)`; fórmula `_chanceVisitorAppear = _popularity * ((_loc2_ + (rand*(_loc3_*2) - _loc3_))/2) * 0.75`; mínimo 5 entre 10h e 21h; `hall.boothOpen` multiplica por 1.2; depois `*= _maxVisitor / (_maxVisitor + visitantes)`. Fora dessas horas `_loc2_ = _loc3_ = 0`.
- Lojas: `Booth.tick` (~433) abre a partir das 10h (ou entre 9h e 10h com chance `gameMinute/60*100`), fecha depois das 22h/antes das 9h quando não há visitantes. `Gameplay.addBooth` (~2857) define `boothOpen = gameHour >= 9 && gameHour < 22`.
- Visitantes: `Visitor.worldTimeCheck` (~1227) começa a mandar visitantes embora às 21h e com certeza às 22h/antes das 9h; `initDestinationList` (~519) usa `floor((21 - gameHour)/2)`; `searchDestination` (~566) usa `min((22 - gameHour)/12, 1)`.
- Outros sistemas com hora fixa: `Subway.updateTrain` (~69) só solta passageiros entre 10h e 21h (fórmula com `abs(15 - hour)`); `BoothHall.tick` (~294) tem `stillBooking` a partir das 15h; `Employee` tem turno padrão `_startWorkTime=9`, `_finishWorkTime=19`; `MainGameplay.SoundManagement` (~1098) e o céu/iluminação (~2777) trocam faixas de horário.
- O HUD mostra `Day N` em `UI_GameInterface.UpdateSpeed` (~275), o relógio em `UI_Clock` (`gameClock.hour/minute`) e a velocidade em `MainGameplay.UpdateSpeed`. Autosave às 09:00 (`MainGameplay.UpdateGame` ~1236).

**O que muda**

- O shopping passa a abrir às **08:00** e fechar às **22:00**.
- Curva de movimento única e explícita: 08–09 e 21–22 fracos (abertura/fechamento), manhã moderada, tarde com pico (ex.: 14–18), noite caindo até 22.
- Todas as regras de horário passam a ler as mesmas constantes/faixa horária, em vez de cada arquivo ter seu próprio `9`/`10`/`21`/`22`.

**Etapas pequenas**

1. Criar em `DefaultSetting` (ou lista existente) as constantes `HOUR_OPEN=8`, `HOUR_CLOSE=22` e uma tabela de peso de movimento por hora (incluindo 08–09 e 21–22 fracos). Ainda sem mudar o comportamento.
2. Trocar `Gameplay.UpdateGameTime` para usar a tabela de peso por hora, mantendo popularity, limite `_maxVisitor` e bônus do Hall; remover o mínimo fixo 5 e o corte rígido 10–21.
3. Alinhar `Booth.tick`, `Gameplay.addBooth`, `Visitor.worldTimeCheck`, `initDestinationList` e `searchDestination` para 08h/22h (abertura a partir das 8h; início de saída às 21h ou 22h; ajustar fator de destinos para a nova janela).
4. Alinhar `Subway.updateTrain`, `BoothHall.tick`, janelas de visitantes especiais, `SoundManagement`, céu/iluminação e turno padrão de `Employee`. Manter bandidos apenas no horário noturno.
5. Ajustar textos/tutoriais que citam 9h/22h e conferir a missão que exige `gameHour == 9 && gameMinute == 0` (~4672); decidir se vira 08:00.
6. Balancear a curva com 2–3 dias de jogo e registrar os números finais em `DefaultSetting`.

**Sprites necessários**

- Nenhum sprite novo. Reutilizar `UI_Clock`, `dayPassedText`, animações `Open`/`Close` da `Booth` e a legenda/relógio já existentes.

**Riscos**

- Existem muitos horários espalhados pelo código; é fácil esquecer um (metrô, Hall, visitantes especiais, música, bandidos, missão, funcionários).
- Visitas podem ficar sem loja aberta no começo da manhã ou presas perto das 22h.
- Autosave às 09:00 e missões/tutoriais podem depender dos horários antigos.
- Mudar a fórmula de chegada mexe no equilíbrio de dinheiro e popularidade; testar com calma.

**Como testar**

- Novo jogo: confirmar relógio andando, abertura às 08:00 e fechamento às 22:00.
- Observar movimento por faixa horária (08–09 fraco, tarde mais cheio, 21–22 caindo); nenhum visitante deve ficar preso dentro do shopping depois das 22h.
- Metrô não deve despejar visitantes fora da janela; Hall, música, céu, bandidos e botões de velocidade coerentes.
- Salvar/carregar um save antigo e confirmar que abre normalmente; compilar sem erros no FFDec.

---

### 9.1 – Perfis de consumidor (família, trabalhador, turista, luxo)

**O que já existe no jogo**

- `Visitor` (`src/scripts/Instance/Visitor.as`) já tem: `_mood` (começa em 50), `_currentCash` aleatório `(20..99)*10` na criação, `visitTime=30`, `_lowerCashTreshold=10`, `_restRoomPercentage`, `dirty`/`dirtyLevel`, `_gender` (via `VisitorList.compareGenderByType`), `_favoriteList` e `_car`.
- Preferências: `setFavoriteList` (~198) faz 10 sorteios com `FavoriteList.getRandomFavorite`; 60% vêm da lista do tipo de visitante (`VISITOR_TYPE_LIST`, 20 tipos) e 40% da lista do país (`COUNTRY_FAVORITE_LIST`, 5 países), com pesos por repetição. `FavoriteList` (`src/scripts/Instance/constant/FavoriteList.as`) também tem favoritos de visitantes especiais.
- Localização hoje é só por país: `WorldMapRelation` tem 5 países (Índia, Rússia, Arábia, Itália, Grã-Bretanha) e `VisitorList.VISITOR_ORIGIN` define quais classes de visitante cada país gera. Não há perfil explícito, população, renda, necessidades ou localização por andar/região.
- Consumo: `Visitor.visitingProgress` (~1919) calcula chance de compra com humor, `BoothList.getBoughtChance` e modificadores de tipo; `getRealBoughtChance` (~2159) usa o limiar de itens; `payTime` (~1849) desconta `_currentCash`. O caixa inicial é ajustado por carro (×1.5) e popularidade (`×(1 + popularity/150)`).

**O que muda**

- Criam-se 4 perfis: **Família**, **Trabalhador**, **Turista** e **Luxo**, cada um com preferências de categorias, faixa de orçamento, tempo de visita, necessidades (ex.: banheiro/alimentação/diversão) e horários de maior presença.
- O perfil é sorteado na criação do visitante, ponderado pela origem/país, horário e localização do shopping (andar/região e âncoras próximas, como metrô, estacionamento, praça de alimentação, cinema, hall).
- O perfil passa a influenciar favoritos, chance de compra e duração da visita; o jogador consegue perceber o perfil (detalhe do visitante e/ou legenda).

**Etapas pequenas**

1. Tabela de perfis em `FavoriteList` (ou lista nova só de dados): preferências, orçamento mínimo/máximo, `visitTime`, necessidades e pesos por país/hora. Ainda sem uso no jogo.
2. `Visitor` ganha campo `_profile` com valor padrão ao carregar saves antigos; escolha do perfil na criação (usando `visitorList`/`country`/`gameHour` e, opcionalmente, localização).
3. Aplicar o perfil ao orçamento inicial, duração da visita e favoritos (perfil complementa ou modula o 60/40 atual, sem apagar `FavoriteList`).
4. Aplicar o perfil à chance de compra e às necessidades (banheiro/limpeza/fome), com multiplicadores suaves guardados em tabela.
5. Localização: pesos por país + andar + proximidade de âncoras (metrô, estacionamento, cinema, praça de alimentação) no momento do sorteio; documentar a regra numa legenda.
6. Exibir o perfil no `UI_VisitorDetailInformation`/legenda e equilibrar preços, caixa e duração com 2–3 dias de teste.

**Sprites necessários**

- Nenhum sprite novo obrigatório no MVP: reutilizar os sprites `Visitor*`, ícones e painéis existentes (`UI_VisitorDetailInformation`, legenda, `UI_ParameterDetail`).
- Se forem criados 4 ícones de perfil, registrá-los em `docs/SPRITES.md` com tamanho/quadros e usar um ícone existente como provisório até o sprite definitivo (**PRECISO DO SPRITE**).

**Riscos**

- Existem 20 classes de visitante e 5 países; regras demais por classe ficam difíceis de balancear. Preferir tabela única por perfil + pesos por país.
- Perfis invisíveis ao jogador parecem não existir; é importante mostrar o perfil em algum lugar.
- Saves com visitantes já na tela precisam de valor padrão para `_profile` e campos novos.
- O perfil pode concentrar todos os visitantes num único tipo de loja e quebrar o equilíbrio; validar a distribuição.

**Como testar**

- Em vários dias, confirmar que aparecem os 4 perfis e que orçamento/tempo/favoritos mudam de forma perceptível.
- Comparar um shopping com metrô/cinema/praça de alimentação com outro sem essas âncoras: a mistura de perfis deve mudar.
- Abrir o detalhe de um visitante e ver o perfil; salvar/carregar save antigo; compilar sem erro.

---

### 9.2 – Demanda (loja não garante faturamento; considerar população, poder aquisitivo, concorrência, horário, popularidade, estação e categoria)

**O que já existe no jogo**

- `Visitor.searchBoothOf` (~954) escolhe a loja de forma **uniforme** entre as lojas abertas do tipo desejado, ignorando distância, andar, preço e concorrência (só exclui o destino atual e a última loja marcada como quebrada/cheia).
- `Visitor.initDestinationList` (~519) e `searchDestination` (~566) usam favoritos, dinheiro disponível, horário e eventos do Hall. `Visitor.tick` (~983) e `visitingProgress` (~1919) calculam a compra.
- Fluxo do shopping: `Gameplay.UpdateGameTime` usa `_popularity`, `_chanceVisitorAppear`, `_maxVisitor`, quantidade atual de visitantes e bônus do Hall; `resetDay` (~4128) soma `revenue` e visitas por loja em `_lastBoothReport`; `Visitor.getPriceOf` (~2175) usa `BoothList.getAverageItemPriceByType` e já multiplica por `1 + popularity/150`; `BoothList` guarda preços, chances e capacidades por loja.
- Não há população, poder aquisitivo, concorrência entre lojas, peso por andar/localização nem estação.

**O que muda**

- Cada loja passa a ter uma **pontuação de demanda** calculada a partir de: população da região/país, poder aquisitivo, afinidade com perfis (9.1), horário (9.7), popularidade, categoria, concorrência (lojas iguais próximas dividem clientela), estação/evento (gancho para 9.9) e acessibilidade (gancho para 9.4/9.6).
- O visitante deixa de escolher loja no chute: usa a pontuação para sortear o destino e para modular a chance de compra. Loja repetida não garante faturamento.

**Etapas pequenas**

1. Criar uma função pura de cálculo de demanda (ex.: `calculateDemand(booth, visitor)` dentro de `Gameplay`/`Visitor` ou tabela em constante) com valores padrão que reproduzam o comportamento atual. Sem mudar o sorteio ainda.
2. Usar a pontuação em `Visitor.searchBoothOf` (sorteio ponderado entre candidatos válidos), mantendo favoritos e evitando loja fechada/quebrada.
3. Concorrência local: lojas do mesmo tipo no mesmo andar/região reduzem a demanda umas das outras; mostrar esse efeito na legenda/detalhe da loja.
4. Ganchos externos: multiplicador de horário (9.7), perfil (9.1), estação/evento (9.9), acessibilidade (9.4/9.6) e preço (9.10), todos lidos da mesma tabela.
5. Cache/atualização: recalcular no máximo por minuto de jogo ou por mudança de loja/visitante para não pesar com 150 visitantes.
6. Exibir uma estimativa de demanda no detalhe da loja/legenda e equilibrar.

**Sprites necessários**

- Nenhum sprite novo obrigatório. Reutilizar ícones de loja e o painel de detalhe existente; se houver indicador visual de “demanda alta/baixa”, usar ícones existentes ou registrar os novos em `docs/SPRITES.md`.

**Riscos**

- É a mudança mais sensível ao equilíbrio: pode deixar lojas sem clientes ou gerar dinheiro fácil demais.
- Cálculo por visitante a cada frame pode custar desempenho; usar cache e valores inteiros.
- Não pode deixar visitante sem destino quando todas as pontuações forem zero: manter fallback para sorteio uniforme.
- Precisa conversar com favoritos, visitantes especiais, Hall, missões e preços atuais; registrar a ordem dos multiplicadores.
- Saves antigos não têm campos novos de demanda; qualquer estado salvo precisa de padrão.

**Como testar**

- Abrir duas lojas iguais no mesmo andar: com a segunda, o faturamento de cada uma deve cair e a legenda deve explicar a concorrência.
- Estações/horas diferentes mudam o movimento e a procura por categoria; lojas com perfil compatível vendem mais.
- Nenhum visitante fica parado sem destino; 150 visitantes sem queda forte de FPS; salvar/carregar; compilar sem erros.

## FASE 2 – Economia

### 9.10 – Finanças: receita, despesas, preços, empréstimos e concorrência

**O que já existe no jogo**
- Receita: `Booth.revenue` e `Booth.visitorVisit`, incrementados em `Visitor.payTime` (1849); preços base em `BoothList.AVERAGE_PRICE`, `BOOTH_BOUGHT_CHANCE` e `BOOTH_ITEM_TRESHOLD`; `Visitor.getPriceOf` (2175) aplica variação aleatória de ±5% (exceto cinema) e multiplica por `1 + popularidade/150`; `Visitor.getRealBoughtChance` (2159) e `visitingProgress` (1919) definem a chance de compra.
- Custos de construção, upgrade e contratação: `BoothList.BOOTH_PRICE`, `UPGRADE_COST`, `FACILITY_PRICE`, `FACILITY_UPGRADE`, `HALL_PRICE`, `HALL_UPGRADE`, `EXPAND_COST`, `PARKING_COST`; `Gameplay.buildProgress` (2480), `hireProgress` (2700), `addCash` (3809) e o setter `cash` (3788).
- Salários: `Employee.getWage`, `payTime`, `workTimeCheck`; `VisitorList.STAFF_WAGE`, `STAFF_PRICE`, `STAFF_PROMOTE`; `Gameplay._lastStaffReport`; débito via `addCash(-wage)`.
- Fechamento diário: `Gameplay.resetDay` (4128) monta `_lastBoothReport`, `_lastStaffReport` e os relatórios de construção, upgrade, contratação, extra, transferências, Hall e miscelânea, e zera os contadores. `MainGameplay.updateStatistic` (2275) e `initBudget` (2610) preenchem `UI_BudgetPage_269` (`incomeList`, `expenditureList`, `profitList`, `totalEarning`, `descriptionList`, `visitorList`, `reportCheckBox`, `checkSlideBar`), aberta por `UI_GameInterface.showStatistic`/`btnStatistic`.
- Outros custos já existentes: estacionamento (`ParkingLot.getParkingCost`, `CarObject`), eventos do Hall (`BoothHall.addEventCost` 511), roubos/vilões ligados a `_cashSpent` (`Gameplay.createRandomVisitor` 1357), desgaste de loja (`Booth.tick` 433, `boothBroken`, upgrade `Generator Set`).
- NÃO existem: aluguel, energia, água, manutenção preventiva, impostos, empréstimos/dívidas/juros, preços ajustáveis pelo jogador, concorrentes, histórico diário (só o snapshot `last*` do último dia) nem separação formal entre caixa e resultado.

**O que muda**
- Separar caixa (`Gameplay._cash`) de resultado diário (receita − despesas). Criar linhas recorrentes por dia: aluguel do prédio/andar, energia (por loja/instalação aberta, com multiplicador por iluminação/upgrades), água (lojas que usam água, banheiros e alimentação), manutenção (percentual do valor construído/upgrades, reduzida por faxineiro/segurança/eletricista ou upgrade) e salários (já existentes). Cada linha entra em `_lastExpenseReport` e é debitada em `resetDay`, com valor default 0 para saves antigos.
- Preços ajustáveis por loja: criar `priceModifier:Number = 1` em `Booth` e no save. `Visitor.getPriceOf` multiplica o preço base por `priceModifier`; `Visitor.getRealBoughtChance`/`visitingProgress` penaliza a demanda quando o preço fica acima do médio e aumenta a margem quando fica abaixo, com elasticidade por categoria e perfil (9.1/9.2). Adicionar controle deslizante no detalhe da loja (`UI_BoothDetailInformation`/`BoothMenuAppear`), reutilizando `UI_BudgetSlider`/`UI_SliderBar`, com faixa e passo em `BoothList`/`DefaultSetting`. Salvar em `MainProgram.saveBoothData`/`loadBoothData` com default 1.
- Empréstimos: limite por país/popularidade/reputação (9.9), juros diários/semanais, parcelas automáticas descontadas no `resetDay`; campos `loanPrincipal`, `loanDailyPayment` e `loanDaysLeft` em `MainProgram`/save (`autoSaveData`/`saveData`) com default 0. Atraso gera juros/penalidade simples (sem falência dura no início) e bloqueia novo empréstimo enquanto houver um ativo; notificação em `UI_GameInterface.addNotification`.
- Concorrência: versão simples por país/categoria/faixa de preço, calculando participação de mercado a partir de `countryData` e `BoothList`, sem lojas NPC no mapa na primeira versão. Reduz a demanda de 9.2 quando o jogador repete lojas ou cobra acima do preço e reage a preço/popularidade com defasagem diária. Se a versão completa for inviável, usar um índice de concorrência por categoria no país, exibido no relatório.
- Nova tela "Finanças" reaproveitando `UI_BudgetPage_269` (abas ou lista expansível) e/ou `legendBox`, mostrando caixa atual, resultado do dia, previsão de custos fixos, empréstimo ativo, preço médio versus preço da loja e índice de concorrência.

**Etapas pequenas**
1. Mapear o formato numérico do orçamento atual e criar valores de balanceamento em `DefaultSetting` (ou bloco único): `ECONOMY_RENT_PER_DAY`, `ECONOMY_ELECTRICITY_*`, `ECONOMY_WATER_*`, `ECONOMY_MAINTENANCE_*`, `LOAN_*`, `PRICE_ELASTICITY`. Teste de regressão: abrir `btnStatistic` antes e depois.
2. Adicionar as linhas recorrentes em `Gameplay` (`_lastExpenseReport` e afins) e descontá-las em `resetDay`; exibi-las em `initBudget`/`updateStatistic` com default 0 em saves antigos.
3. Implementar `priceModifier` em `Booth`, salvar/carregar com default 1, aplicar em `Visitor.getPriceOf` e na penalidade de `getRealBoughtChance`/`visitingProgress`, e adicionar o slider no detalhe da loja.
4. Implementar empréstimo: contratar/pagar em `MainGameplay`/`Gameplay`, campos no save com default 0, juros diários no `resetDay`, quitação automática e bloqueio de dois empréstimos simultâneos.
5. Implementar o índice de concorrência por país/categoria e usá-lo na demanda de 9.2; exibir na tela. Opcionalmente, depois, dar efeitos visuais/mapa.
6. Balancear em partida nova e em save antigo, comparando lucro líquido de 7 dias; garantir que o jogador não quebre nos primeiros dias.

**Sprites necessários**
- Nenhum sprite de jogo novo na primeira versão: reutilizar `UI_BudgetPage_269`, `UI_BudgetSlider`, `UI_CheckBox`, `UI_BarInputDialog` (apenas texto/nome; para valores usar slider/campos existentes), `UI_Button*`, `legendBox`, `cashLabel`, `currentCashShown`, `CashSymbol` e `BanditDropCoin`.
- Ícones novos de aluguel, energia, água, manutenção, empréstimo e concorrente: registrar em `docs/SPRITES.md`, usar provisoriamente `UI_Button*`/moeda e avisar "PRECISO DO SPRITE" antes da arte final.

**Riscos**
- `resetDay`, `initBudget` e `updateStatistic` alimentam todo o relatório diário e o autosave; campos novos precisam de default e leitura tolerante a `undefined`/`NaN`, e `MainProgram.saveCashData`/`loadCashData` e `saveGameplay`/`loadGameplay` devem ser conferidos.
- `getPriceOf`/`getRealBoughtChance` são caminho crítico de compra; preços extremos (0, mínimo, máximo) não podem travar vendas, gerar `NaN` ou inflação descontrolada.
- Empréstimo pode gerar dívida infinita ou caixa negativo; limitar juros, parcelar e evitar bloqueio total do jogo.
- Concorrência opaca pode confundir; explicar sempre em texto (`legendBox`/dicas) e centralizar os multiplicadores.
- Manter a formatação de moeda consistente com `dolarSymbol` e os textos de `ShopText`.

**Como testar**
- Partida nova: construir 2 lojas, abrir `btnStatistic` e conferir aluguel, energia, água, manutenção e salários, com a soma fechando com o caixa.
- Passar 1 dia em velocidade 3x, conferir o débito no caixa e no relatório; carregar save antigo e confirmar linhas novas zeradas e sem erro.
- Ajustar o preço de uma loja em ±20%, observar visitas, compras e receita por 2 dias; testar mínimo e máximo sem travar compras nem gerar `NaN`.
- Contratar empréstimo, avançar 3 dias e ver parcelas/juros; tentar segundo empréstimo (deve bloquear); salvar, fechar e carregar (estado preservado).
- Abrir duas lojas iguais em país com concorrência maior e comparar o fluxo médio.

---

### 9.9 – Calendário, estações, reputação e marketing

**O que já existe no jogo**
- Contador de dias `theRoot.dayPass`, incrementado em `Gameplay.resetDay` (4128) e exibido por `UI_GameInterface.UpdateSpeed` como `"Day " + theRoot.dayPass`; relógio em `_gameHour`/`_gameMinute` e `UI_Clock`; não há data, mês, ano nem estações.
- Eventos existentes: `BoothHall` (`dayPassEvent`, `dayEventLeft`, `stillBooking` às 15h, `startTheEvent` 350, `setDisplayEvent` 156–189 com CAR_SHOW/ELEC_EXPO/LIVE_CONCERT/ORCHESTRA, preços `getItemPrice` 470, `getTicketPrice` 489, `getAddEventPrice` 500 e `addEventCost` 511) — apenas no Hall; visitantes especiais com janelas por hora (`Gameplay.checkSpecialVisitorAvailable` 1210 e `checkSpecialVisitor`); missões (`MissionList`, `Gameplay.setComboMission` 4598, `MainGameplay.MissionManagement`/`checkMissionSucceed`); conquistas (`MainProgram.unlockAchievement` 2198, `AchievementList`); popularidade (`Gameplay._popularity`, `updateNextDayPopularity`, `UI_GameInterface.popularityMeter`); dicas (`tipsPanel`).
- Localização: 5 países em `WorldMapRelation` (India, Rusia, Arabian, Italy, Britain), com preferências por país em `FavoriteList.COUNTRY_FAVORITE_LIST` (40% dos favoritos); `MainProgram.updateCountry` simula os demais países.
- NÃO existem: calendário, meses, datas comemorativas, estações do ano (clima/visual), reputação separada da popularidade, marketing/patrocínio nem eventos fora do Hall.

**O que muda**
- Calendário: derivar data (dia do mês, mês, ano, dia da semana) de `dayPass`, sem mudar a origem (`MainProgram.dayPass`). Constantes em `DefaultSetting` ou `CalendarList`: dias por mês (ex.: 30), meses (ex.: 12), duração das quatro estações (3 meses cada) e início do ano. Se for necessário criar classe nova e o FFDec não importar, usar métodos estáticos em `DefaultSetting`/`ShopText` ou avisar antes.
- Estações: Primavera, Verão, Outono e Inverno, cada uma durando N dias configuráveis. Afetam a demanda por categoria (ex.: Verão favorece sorvete/entretenimento; Inverno favorece café/roupas; Outono favorece livraria; Primavera favorece presentes) via multiplicadores em `BoothList`/`FavoriteList`; podem alterar céu/iluminação (`MainGameplay.drawSky` e faixas de horário em 2777) e usar partículas simples, sem clima 3D. Guardar apenas `dayPass` como fonte da verdade e derivar estação/data; qualquer campo novo precisa de default seguro.
- Calendário de eventos: datas fixas (Natal em 25/12, festival gastronômico, exposições, atividades infantis, promoções) e/ou eventos com seed determinística a partir de `dayPass`; duram X dias e aplicam modificadores em demanda, preço, fluxo, humor ou tráfego. Natal e festivais entram como eventos de calendário, não no Hall (que mantém seus shows). Exibir o próximo evento no HUD/calendário.
- Reputação: campo `reputation` separado de `popularity` (default neutro) em `MainProgram`, por país. Sobe/desce no fim do dia (`resetDay`) conforme satisfação média (`mood`), lojas quebradas, lixo/banheiros, roubos, eventos atendidos e metas; influencia visitantes especiais, empréstimos, disposição de marcas/eventos e multiplicador moderado de demanda. Precisa ser persistido com default e explicado na UI.
- Marketing: campanhas com custo imediato e duração (ex.: 3/5/7 dias), alvo por perfil de 9.1 (família, trabalhador, turista, luxo), canal (panfleto, rádio, redes, outdoor) com custo/efeito/risco. A campanha atrai perfis específicos (tag/origem no sorteio de `Visitor`), aumenta temporariamente a chance de certos perfis/favoritos e/ou a reputação, mas custa dinheiro e pode ter efeito colateral (expectativa/superlotação). Implementar como lista de campanhas ativas no save com default `[]`; aplicar em `Gameplay.createRandomVisitor`, `Visitor.setFavoriteList` e na demanda de 9.2.
- UI: nova tela "Calendário/Eventos/Marketing" reutilizando `UI_BudgetPage_269`, `legendBox` ou painéis laterais; mostrar data/estação ao lado de `Day X` no HUD (manter `UI_GameInterface.dayPassedText` funcionando com o dia atual). Já existem `tipsPanel`, `btnMailBox` e `addNotification`.

**Etapas pequenas**
1. Adicionar função pura de data/estação a partir de `dayPass` e constantes em `DefaultSetting`; exibir data/estação no HUD junto de `Day X`, sem migração de save. Testar virada de mês, troca de estação e ano.
2. Criar calendário de eventos fixos e modificadores de estação/evento em `Gameplay.UpdateGameTime`/`createRandomVisitor`/`Visitor.getPriceOf`/`getRealBoughtChance` (multiplicadores de demanda e preço por categoria, com constantes em `DefaultSetting`/`BoothList`). Exibir "evento de hoje/próximo evento" no HUD e em `legendBox`. Testar as 4 estações com duração curta temporária.
3. Adicionar reputação em `MainProgram`/save com default neutro, cálculo diário em `resetDay`, efeitos leves em visitantes especiais/eventos/demanda e exibição em `legendBox`/painel estatístico. Testar save antigo e dias com lojas quebradas ou limpas.
4. Adicionar marketing: lista de campanhas ativas no save (`[]` default), tela de contratar/cancelar com custo e duração, alvo por perfil (integrar com 9.1), modificador temporário de atração em `createRandomVisitor`/`updateNextDayPopularity` e notificação ao terminar. Testar custo, duração, término e save/load.
5. Integrar nos demais países via `updateCountry` e no autosave de 09:00, garantindo idempotência entre `resetDay` e `updateCountry`, e balancear em 7–14 dias de jogo.

**Sprites necessários**
- Nenhum obrigatório para o MVP: usar `dayPassedText`, `UI_Clock`, `legendBox`, `UI_BudgetPage_269`, painéis e ícones existentes de `UI_Button*`, `tipsPanel`, `btnMailBox`/notificações.
- Ícones de 4 estações, eventos (Natal, festival, exposição, infantil), reputação (estrelas/coração) e campanhas de marketing: registrar em `docs/SPRITES.md` e usar provisoriamente sprites existentes (ícones de `UI_Button*`, moeda, estrela de conquista); avisar "PRECISO DO SPRITE".
- Efeitos de estação (neve/folhas) podem ser partículas simples sem sprite novo; se necessário, registrar.

**Riscos**
- `dayPass` é usado em saves, autosave, missões (`dayPass>7` em `Booth.tick` e vilões), `resetDay` e `updateCountry`; não renomear nem mudar o tipo. Data/estação derivada evita quebrar saves.
- Multiplicadores de estação, evento, popularidade, Hall e sinergias podem se acumular e desbalancear; centralizar constantes e aplicar em um único ponto de demanda, com piso e teto.
- Marketing e reputação podem virar obrigatórios ou "pay to win"; manter custo/benefício suave, explicar o efeito e permitir desligar por `DefaultSetting` se necessário.
- Reputação não deve ser confundida com popularidade: nomear claramente na UI e no código, sem reutilizar `_popularity`.
- Eventos de calendário podem coincidir com eventos do Hall; definir se acumulam e limitar os picos.
- Se a implementação exigir classe nova e o FFDec não importar, usar métodos estáticos em classes existentes ou avisar antes.

**Como testar**
- Partida nova: confirmar data e estação no HUD e que `Day` continua funcionando; avançar dias e ver a troca de estação (com duração curta temporária, depois restaurar).
- Forçar `dayPass` para datas de Natal/festival e conferir o evento no HUD, a demanda alterada por categoria e a ausência em hora/país errados.
- Save antigo: carregar e confirmar data derivada correta, reputação default e nenhuma campanha ativa; salvar/carregar preservando tudo.
- Comprar campanha de marketing, ver o custo descontado, a duração, os perfis atraídos (comparar 3 dias com e sem campanha) e a notificação de término; cancelar antes do fim.
- Reputação: provocar lojas quebradas, lixo ou roubo e ver a queda; resolver e ver a recuperação gradual, confirmando que a popularidade não mudou por engano.

---

## FASE 3 – espaço

### 9.5 – Sinergias: enciclopédia, alcance, histórico e explicação dos bônus

**O que já existe no jogo**
- `src/scripts/Instance/constant/ComboList.as`: `BOOTH_AVAILABLE_LIST` com 26 classes (22 lojas, Hall, Restroom, Elevator e ATM) e a matriz `COMBO_AVAILABLE` 26×26, com valores de -3 a +3. `getRelationOf(classeA, classeB)` devolve a força da relação.
- `MainGameplay.BoothCreated` (linha 3265; cálculos nas linhas 3340–3510) e `BoothDestroyed` (linha 3537; cálculos a partir de 3645) comparam cada construção com vizinhos do mesmo piso (bordas a até 84 px), consultam `ComboList.getRelationOf` e mostram os efeitos visuais `fxgoodrelation` / `fxbadrelation`. Quando a relação é positiva, disparam `ShopGameEvent.COMBO_FOUND`.
- `Gameplay.setComboMission` (4598) e `checkComboMission` (4622) usam `COMBO_FOUND` para a missão de combos. `Elevator.checkRelation` (404–475) repete a mesma comparação entre elevador, lojas, ATM, banheiro e Hall.
- Exemplos atuais da matriz: `BoothCinema` + `BoothIceCream` = 3; `BoothCinema` + `BoothBurger` = 2; `BoothSport` + `BoothBookstore` = 2; `BoothMusic` + `Hall` = 3; `BoothBookstore` + `BoothCinema` = 2; `BoothDrugStore` × `BoothSalon` = -3; `BoothCafe` × `BoothArcade` = -2. Atenção: `BoothBookstore` + `Hall` hoje é 0, e `BoothCinema` + `BoothSushi`/`BoothSteak` também é 0; só os pares presentes na matriz contam.
- Importante: hoje o combo **não altera vendas nem faturamento**. Ele só gera o efeito visual, o evento `COMBO_FOUND` e a contagem da missão. Não existe enciclopédia, histórico de descobertas nem texto explicando o bônus.

**O que muda**
- Criar uma enciclopédia de combos acessível na interface, listando os pares descobertos, a força (-3 a +3) e uma explicação em português.
- Mostrar o “alcance” da sinergia: mesmo piso, distância horizontal entre bordas de até 84 px (e a regra equivalente usada pelo elevador). O jogador precisa entender por que duas lojas contam ou não como combo.
- Guardar no save o histórico de descobertas (primeira vez que cada par foi construído, país e dia), sem quebrar saves antigos: campo novo com valor padrão `[]`.
- Decidir o efeito real do bônus. Proposta em duas partes: (a) MVP só documenta o efeito visual/missão existente; (b) em etapa seguinte, aplicar um modificador econômico simples, por exemplo +2% na chance de compra por ponto positivo e -1% por ponto negativo, calculado no momento da compra (`Visitor.visitingProgress` / `payTime`). O valor fica em um só lugar (`ComboList` ou `DefaultSetting`) e só é aplicado se o jogador aprovar a mudança de balanceamento.

**Etapas pequenas**
1. Gerar uma tabela legível dos pares positivos e negativos a partir de `ComboList` (nomes amigáveis com os métodos já existentes `BoothList.compareNameByType` / `compareShowNameByType`) e revisar os exemplos pedidos (cinema + restaurante, academia + loja esportiva, livraria + espaço cultural). Se algum par desejado não existir na matriz, anotar para ajuste posterior, sem mexer na matriz na primeira etapa.
2. Adicionar `comboHistory` ao save em `MainProgram.saveGame` / `loadGame` (dentro de `gameplayData[country]` ou no nível global, com padrão `[]`) e registrar a descoberta quando `BoothCreated`/`BoothDestroyed`/`Elevator.checkRelation` encontrarem relação diferente de zero, evitando duplicatas e mantendo ordem estável.
3. Criar um painel de enciclopédia reutilizando um painel já existente (`legendBox`, `tipsPanel` ou o padrão de `UI_BudgetPage_269`) com `TextField` HTML, sem criar classe nova se possível. Exibir todos os pares ou “???” para os ainda não descobertos, a força e o texto de explicação/alcance. Abrir por um botão existente ou reutilizado na HUD (`UI_GameInterface`).
4. Se a etapa 4 do item 9.5 (bônus econômico) for aprovada, calcular e armazenar o modificador de combo por loja ao construir/destruir (recalcular também ao carregar o save) e usá-lo em `Visitor.visitingProgress` e/ou `payTime`. Alterar a matriz `COMBO_AVAILABLE` só se o usuário pedir.
5. Ajustar textos e testar salvamento: construir um par positivo, ver o registro no histórico e na enciclopédia; salvar, recarregar e confirmar que o histórico continua; demolir uma loja e conferir que o painel/efeito atualiza.

**Sprites necessários**
- Nenhum sprite obrigatório para o MVP em texto: reutilizar `legendBox`/`tipsPanel`, os efeitos `fxgoodrelation`/`fxbadrelation` e os ícones de ajuda/legenda existentes.
- Se for criado um botão próprio de “Enciclopédia de Combos”, registrar em `docs/SPRITES.md` (sugestão: ícone de livro/estrela, 32×32, 1 quadro) e usar provisoriamente o ícone de legenda/ajuda existente. Avisar “PRECISO DO SPRITE” apenas se o ícone provisório não servir.

**Riscos**
- Pares duplicados ou invertidos (A+B e B+A) contados duas vezes; resolver com chave ordenada por classe.
- `BoothCreated`/`BoothDestroyed` mexem também com save/load e efeitos visuais; uma alteração descuidada pode duplicar efeitos ou não recalcular combos ao carregar.
- `Elevator.checkRelation` pode ser confundido com bônus de venda; ele hoje só calcula relação visual/estrutural.
- Criar classe nova de UI pode falhar na importação do FFDec; preferir editar classes existentes.
- Aplicar bônus econômico muda o balanceamento e pode tornar combos obrigatórios; manter valores num só lugar e testar com e sem combos.

**Como testar**
- Construir duas lojas com par positivo conhecido (ex.: `BoothCinema` + `BoothIceCream`) e conferir o efeito visual e o registro na enciclopédia.
- Construir um par negativo (ex.: `BoothDrugStore` + `BoothSalon`) e conferir a explicação de penalidade.
- Salvar, voltar ao menu, carregar o save e verificar se o histórico persiste.
- Carregar um save antigo (sem `comboHistory`) e confirmar que abre sem erro, com histórico vazio.
- Se o bônus econômico for aprovado, comparar o faturamento de uma loja com e sem vizinho de combo por alguns dias e conferir que o valor bate com a regra documentada.

---

### 9.4 – Circulação: distância, corredores, capacidade de escadas/elevadores, sinalização e acessibilidade

**O que já existe no jogo**
- `Visitor.searchBoothOf` (954–981): escolhe a loja de destino **uniformemente ao acaso** entre as candidatas abertas; não considera distância, piso, lotação, preço nem concorrência. `Visitor.initDestinationList` (519) também sorteia destinos da lista de favoritos.
- Movimento: `Visitor.WalkingCheck` (registrado em `ENTER_FRAME`) move os visitantes; a velocidade base é `_speed = 2` e `_runModifier = 2`. `Gameplay.MAX_VISITOR = 150` limita a população total.
- Elevadores: `Elevator.as` tem `_waitingList`, `insertVisitor`, `visitorEnter`/`visitorExit`, `canBeEntered`, `willBeEnteredBy`, `getMaxCapacity()` (usa `BoothList.getMaxVisitor` e o upgrade “Deluxe Elevator” para dobrar a capacidade) e animações de porta. Já existe espera quando não cabe.
- Escadas rolantes: `Escalator.as` tem `goUpVisitorList`, `goDownVisitorList`, `moveUpVisitor`/`moveDownVisitor` (velocidade 0.4) e `addVisitor`/`removeVisitor`; não há limite explícito de capacidade nem fila organizada.
- Pisos: `src/scripts/Floor.as` é apenas visual (`leftFloor`, `middleFloor`, `rightFloor`, `setWidth`); a lógica de andares fica em `Gameplay.addFloor` / `floorList` e nas posições dos objetos.
- `UI_Minimap.as` já desenha um minimapa; `UI_GameInterface.legendBox`/`tipsPanel` já exibem mensagens. Não existe índice de congestionamento, distância preferida, sinalização nem acessibilidade.

**O que muda**
- Simulação simples de circulação: o visitante passa a preferir lojas mais próximas e pisos de acesso mais fácil, em vez de sortear todas com o mesmo peso.
- Corredores e áreas comuns passam a medir ocupação por piso/trecho; acima de um limite, os visitantes andam um pouco mais devagar ou evitam aquele piso, sem travar o fluxo.
- Elevadores e escadas rolantes ganham capacidade explícita e fila; se estiverem cheios, o visitante espera mais ou escolhe outro destino.
- Sinalização e acessibilidade entram como melhorias compráveis ou modificadores globais que reduzem o custo de distância e aumentam a capacidade efetiva de elevador/escada. Para não criar classes novas, começar com um modificador global/por piso salvo em campo novo com padrão 0.

**Etapas pequenas**
1. Medir antes de mudar: criar um diagnóstico simples (via `legendBox` ou log de teste) com visitantes por piso, tamanho de `_waitingList` dos elevadores, quantidade de visitantes nas escadas e ocupação de cada trecho. Conferir se o jogo já fica instável em 150 visitantes.
2. Em `Visitor.searchBoothOf`, trocar o sorteio uniforme por escolha ponderada: calcular `distância horizontal entre visitante e borda da loja` + penalidade por diferença de piso (tempo estimado de elevador/escada). Quanto maior o custo, menor o peso. Manter favoritos, necessidades e lojas fechadas/quebradas funcionando como hoje.
3. Definir trechos de corredor por piso (faixas de x) e contar visitantes presentes; se passar de um limite, aplicar redução pequena de velocidade e/ou aumentar o custo de escolha daquele piso. Mostrar aviso no `legendBox` (“Corredor do piso X congestionado”). Nunca bloquear totalmente a passagem.
4. Adicionar capacidade e fila às escadas (`Escalator`): limite de visitantes por direção (constante no próprio arquivo ou em `DefaultSetting`), fila de espera simples e liberação por vaga. No elevador, apenas expor o tamanho da fila e usar a capacidade já existente; corrigir se o visitante ficar preso quando a fila cresce.
5. Sinalização/acessibilidade: criar um modificador (ex.: compra “Sinalização” na lista de extras existente ou campo `signageLevel` com padrão 0) que reduz a penalidade de distância/piso e/ou aumenta a capacidade efetiva de elevador/escada. Se for melhor usar upgrades já existentes em `UpgradeList`, reutilizar o padrão em vez de criar outro sistema.
6. Ajustar a visualização: usar `UI_Minimap` ou mensagens no `legendBox`/`tipsPanel` para indicar lotação; só criar mapa de calor se for barato e sem nova classe de UI.
7. Testes de estresse: shopping com vários pisos, lojas repetidas no mesmo piso e piso distante; comparar antes/depois e garantir que visitantes não ficam presos, não somem e que o FPS não despenca.

**Sprites necessários**
- Nenhum sprite obrigatório: a simulação reutiliza `Floor`, elevadores, escadas, `Visitor`, `UI_Minimap` e textos do `legendBox`.
- Se for feito mapa de calor/sobreposição de corredores, registrar em `docs/SPRITES.md` (sugestão: textura/ícone de congestionamento) e usar provisoriamente os avisos em texto.
- Se “Sinalização” virar uma melhoria vendável na loja de upgrades, reutilizar o ícone de upgrade existente; se exigir ícone próprio, registrar “PRECISO DO SPRITE”.

**Riscos**
- Desempenho: avaliar custo para muitos visitantes em cada tomada de decisão; evitar recalcular todos os pares em `ENTER_FRAME` e usar cache por piso/lista de lojas.
- Regressão de comportamento: a IA de `Visitor` é grande e cheia de estados; mudar a escolha de destino pode criar visitantes parados, em loop ou sem conseguir voltar para casa. Testar também saída e entrada de elevador/escada.
- Elevador e escada são código delicado; uma fila mal feita pode travar todos os visitantes de um piso.
- Balanceamento: dificultar demais a circulação pode fazer o shopping parecer vazio mesmo com popularidade alta; manter limites suaves e ajustáveis em `DefaultSetting`.
- Salvar campos novos sem padrão quebra save antigo; sempre usar `default` no `loadGame`.

**Como testar**
- Construir duas lojas do mesmo tipo em pisos diferentes e observar se o visitante prefere a mais próxima na maioria das vezes.
- Lotar o corredor de um piso e verificar redução suave de velocidade e aviso, sem visitantes travados.
- Construir elevador e escada, colocar a capacidade no limite e conferir se a fila anda e se o visitante escolhe outro destino quando a espera é grande.
- Testar com 100–150 visitantes e jogar em 1x, 2x e 3x sem queda perceptível de desempenho.
- Salvar/carregar com os campos novos e confirmar que os valores antigos recebem padrão 0/falso.

---

### 9.6 – Acesso por carro, metrô, ônibus, bicicleta e a pé

**O que já existe no jogo**
- `Instance/Visitor.as`: no fim do construtor (linhas 299–310), depois de criar o visitante, `countParkingLot()` (`Visitor.as`, 365) sorteia com `Calculate.chance`; se passar, chama `createCar(this)` (CarObject). Se `_car != null`, `_currentCash *= 1.5`; em seguida `_currentCash *= 1 + popularity / 150`. O carro já é um modo de chegada que dá mais dinheiro ao visitante.
- `Instance/ParkingLot.as` (172 linhas): `_carList`, `_carQueue`, `getParkingCost`; `BoothList.PARKING_COST = [0,10,40]`, `FACILITY_LIST`/`FACILITY_PRICE` já incluem `ParkingLot`; `CarObject.as` (564 linhas) tem `MAX_SPEED = 5`, `MovingCar`, `searchParkingArea`, `checkEnteringParking`, `arriveParking`, `rideToGoHome`, `leaveMall`, `addAgain`, `carType` e `colorCode`. Não há controle explícito de “vagas cheias”: o estacionamento usa lista/fila e posições visuais.
- `Subway.as` (197 linhas): `updateTrain(69)` com `trainDelay = 30`; a chance de trem é `(6 - abs(15 - gameHour)) * 8 + 25`. `addTrain(100)` cria `SubwayTrain` com direção aleatória e `carriage = rand(4,5)`; se `getNumberVisitor() < min(maxVisitor * 1.5, MAX_VISITOR)` e `10 <= gameHour < 21`, calcula `passanger = max(carriage * round(rand * ((6 - abs(15 - hour)) * 0.6)), 3)` e `trainDropVisitor` cria visitantes com `VisitorList.getRandomVisitorList()` na entrada do metrô. O metrô já é uma fonte de visitantes dependente do horário.
- `MainProgram.beginGame(142–155)`: começa somente com `cityUnlocked = [ShopText.MAP_INDIA]`. `WorldMapRelation.as` tem 5 países (`India, Rusia, Arabian, Italy, Britain`); `FavoriteList.COUNTRY_FAVORITE_LIST` já dá pesos de lojas por país. `MainProgram.updateCountry(293–338)` simula os outros países em segundo plano. Não existe população, renda nem matriz de transportes por país.
- Fora carro/metrô, todos os visitantes nascem nas laterais do shopping via `Gameplay.addVisitor`/`createExtraVisitor`; não há ônibus, bicicleta, ponto de ônibus, ciclovia, tempo de deslocamento nem divisão modal. `Floor.as` é só visual; `ShopFilter.as` é só filtro gráfico.

**O que muda**
- Cada país passa a ter um perfil de acesso (pesos de carro, metrô, ônibus, bicicleta e a pé) guardado em constantes estáticas (em `DefaultSetting.as` ou em `WorldMapRelation.as`, sem criar classe nova), com padrão seguro quando o país não tiver dados.
- Ao criar visitante, sortear um modo de chegada conforme o perfil do país, disponibilidade (estacionamento construído, metrô construído, etc.) e capacidade. O metrô deixa de criar visitantes em paralelo sem controle: ou o sorteio modal gera o visitante e o trem só o transporta, ou `Subway.addTrain` passa a consultar o mesmo sorteio, sem contar duas vezes.
- Carro: vagas, ocupação, fila e lotação do estacionamento; carro cheio redireciona para outro modo ou reduz a chegada. O bônus de +50% no dinheiro do visitante deve virar característica do perfil (ex.: turista/luxo), não de todo mundo que estaciona.
- Metrô: capacidade e frequência explícitas por nível/upgrade, além da fórmula atual de passageiros; continua concentrado entre 10h e 21h.
- Ônibus e bicicleta: chegadas periódicas simples e capacidade limitada, reutilizando os pontos de entrada e sprites existentes; a pé permanece o modo padrão.
- Relatório simples de chegadas por modo (contadores por dia) na página de orçamento ou painel de legenda, para o jogador entender o efeito.

**Etapas pequenas**
1. Diagnóstico e contadores: registrar chegadas e capacidade por modo em `Gameplay`/`ParkingLot`/`Subway`, com valores padrão no `loadGame`; salvar e carregar sem quebrar saves antigos.
2. Carro: transformar o estacionamento em sistema de vagas/ocupação com fila, lotação e redirecionamento; manter `CarObject` como está e ajustar apenas a entrada/saída.
3. Metrô: unificar a criação de visitantes (evitar duplicidade) e adicionar capacidade/frequência configuráveis; validar a janela 10h–21h.
4. Perfis por país: tabela de pesos modais em constante estática, com fallback “a pé”; ligar ao `country` atual.
5. Ônibus e bicicleta (versão simples): entradas periódicas com capacidade baixa e sprites provisórios; se não ficar bom visualmente, manter só o efeito de fluxo.
6. Relatório e balanceamento: contadores por modo, custo de estacionamento (`PARKING_COST`), teto de visitantes e ajuste das constantes em um só lugar.

**Sprites necessários**
- Reutilizar: carros de `CarObject` (já existem cores/tipos), `SubwayTrain`, ícones de `UI_ButtonParkingLot`/`UI_ButtonSubway`, `UI_Button*` e painéis atuais.
- Novos (se ônibus e bicicleta forem implementados): ônibus, bicicleta, ponto de ônibus e bicicletário. Registrar em `docs/SPRITES.md` e avisar `PRECISO DO SPRITE: ônibus / bicicleta / ponto de ônibus / bicicletário`. Provisório: usar `CarObject` e `SubwayTrain` existentes ou apenas texto/ícone genérico de UI.
- O MVP (carro + metrô + a pé) não exige sprite novo.

**Riscos**
- Dupla criação de visitantes: `Subway.addTrain` já cria visitantes e `Gameplay.createRandomVisitor` cria por conta própria; ao introduzir divisão modal isso pode dobrar a população. Resolver logo na etapa 3.
- Mexer em `CarObject`/`ParkingLot` pode prender carros ou visitantes em pontos de colisão; toda alteração de movimento precisa de teste visual.
- O bônus de dinheiro do carro (+50%) já existe e afeta a economia; manter bônus separado do modo evita inflação quando ônibus/bicicleta forem adicionados.
- Limite de 150 visitantes (`Gameplay.MAX_VISITOR`) e desempenho com muitos carros; não adicionar pathfinding novo.
- Novos campos de ocupação/contadores precisam de valor padrão em `MainProgram.loadGame`; saves antigos não podem quebrar.
- Se o sistema de mods ainda não exigir classe nova, tudo deve caber nas classes existentes; se ônibus/bicicleta exigirem uma classe própria, avisar antes conforme as regras.

**Como testar**
- Construir estacionamento e jogar um dia inteiro: carros devem ocupar vagas, a fila deve andar e, com lotação, novos visitantes devem mudar de modo ou desistir; o caixa deve registrar as taxas.
- Sem estacionamento construído, confirmar que não nascem carros.
- Observar o metrô entre 10h e 21h: trens com passageiros variando com a hora, sem criar visitantes em dobro e sem passar do teto.
- Comparar dois países com perfis diferentes e ver a proporção de chegadas por modo no relatório.
- Jogar em 1x, 2x e 3x com 100–150 visitantes sem travar; salvar e carregar no meio do dia mantendo contadores e ocupação.
- Conferir que um save antigo (sem os campos novos) carrega com zeros/falso e o jogo continua normalmente.

---

## FASE 4 – Extras

### 9.12 – Incêndios, vazamentos, falhas, apagões, superlotação e acidentes

**O que já existe no jogo**
- `Booth.tick` (linhas 433–470) já desgasta lojas: calcula uma chance de quebra por dia (maior com mais países e menor em lojas de nível alto), reduzida pelo upgrade `Generator Set`, e acumula em `boothBroken`; `Booth.needToRepair`, `boothIsBroken`, `boothBroken` e os relatórios de lojas quebradas já existem.
- `StaffElectrician` e `repairUpdate`/`boothUpdate` em `MainProgram.updateCountry` (linhas 293–338) cuidam de conserto e manutenção; `Visitor.checkElectricityProblem` (linha 3021) já reduz o humor do visitante perto de loja quebrada e mostra a legenda `legendelectricityproblem`.
- O sistema de roubo/alarme já tem timers e eventos: `Gameplay.ALARM_DELAY = 20`, `_alarmTrigger`, `alarmDelay`, `checkBoothRobbed` (linha 1710), `checkAlarm` (linha 1146), `triggerBooth`, `Booth.alarmTrigger`, `ShopGameEvent.ALARM_STOPPED`, `MainGameplay.AlarmOnTriggered`/`AlarmOnStopped`, `StaffSecurity.checkAlarmTrigger` e os arquivos `BGMAlarm`/`SFXAlarm`.
- Limpeza e banheiros já influenciam o humor: `Visitor.throwTrashProgress`, `restRoomCheck`, `dirty`, `_restRoomPercentage`; `Gameplay.addTrash`; `StaffJanitor`.
- Capacidade e lotação já existem de forma local: `Booth.maxCapacity()`, `BoothHall.maxCapacity()`, `Elevator.getMaxCapacity()`/`willBeEnteredBy`, listas de passageiros de `Escalator` e `Subway`.
- `DefaultSetting.as`, `UpgradeList.as` (upgrades extras) e `ShopGameEvent` já oferecem onde pendurar constantes, melhorias e eventos novos.
- **Não existe** nenhum evento de incêndio, vazamento, acidente, superlotação global, seguro, reserva de emergência ou manutenção preventiva. O único uso de `fire` no código é `Employee.fire()` (demitir funcionário).

**O que muda**
- Criar um modelo simples de **condição e risco** por loja, andar e instalação: desgaste, sujeira, carga elétrica, risco de vazamento, idade da loja, visitantes acima da capacidade e cobertura de funcionários. O risco é calculado uma vez por dia (não a cada quadro) e salvo no save com padrão seguro.
- Incidentes só podem ocorrer quando o risco passa de um limite e depois de avisos visíveis (legenda/notificação): fumaça, poça d'água, luz piscando, corredor lotado. Cada incidente tem duração limitada, efeito local e uma forma de prevenção/conserto comprável com o dinheiro do jogo.
- Exemplos de regras: incêndio ligado a loja quebrada + sujeira + poucos eletricistas, mitigado por extintor/seguro; vazamento ligado a banheiro/idade e reduzido por zelador; apagão ligado à carga elétrica e a `Generator Set`; superlotação quando visitantes passam da capacidade do andar/transporte; acidente em escada/elevador cheio ou corredor obstruído.
- Incidentes entram no orçamento existente (`Gameplay.resetDay`, `MainGameplay.updateStatistic`) como despesa/receita separada e podem ser salvos em `gameplayData` com listas vazias e flags falsas por padrão.
- Sem punição puramente aleatória: sempre há aviso, chance influenciada pelas condições e possibilidade de reduzir o risco com investimento; nunca há perda total instantânea.

**Etapas pequenas**
1. Calcular e exibir apenas os indicadores de risco por loja/andar (sem incidentes), com constantes em `DefaultSetting.as`; salvar/carregar com valores padrão.
2. Levar manutenção preventiva e desgaste para o orçamento e para os relatórios diários (`updateStatistic`/`resetDay`), ainda sem eventos.
3. Implementar apagão/falha elétrica com aviso, duração e conserto por eletricista, reutilizando `boothBroken`/alarmes e o relatório de lojas quebradas.
4. Implementar vazamento e sujeira com aviso, efeito local e mitigação por zelador/banheiro.
5. Implementar incêndio com aviso, fumaça, fechamento temporário das lojas vizinhas, seguro e mitigação por investimento.
6. Implementar superlotação e acidentes leves com limites, avisos e chance ligada à circulação; ajustar frequência em 30 dias simulados.
7. Revisar balanceamento, salvar/carregar no meio de um incidente e conferir save antigo.

**Sprites necessários**
- Reutilizar: sprites de loja quebrada/fechada, `fxbadrelation`, `legendelectricityproblem`, ícones de alerta já usados no alarme, sprites de visitante e de funcionário.
- Faltam (registrar em `docs/SPRITES.md`): chamas/fumaça, poça d'água, faísca/apagão, cone ou placa de acidente. Para a primeira versão, usar legenda + sobreposição colorida com sprites provisórios existentes e avisar `PRECISO DO SPRITE` antes da arte final.

**Riscos**
- Eventos aleatórios demais frustram o jogador; a chance deve ser baixa, previsível e sempre precedida de aviso.
- Conflito com o sistema de bandidos/alarme e com os turnos de funcionários.
- Verificação por quadro pode custar desempenho; calcular risco só na troca de dia/hora.
- Campos novos no save precisam de padrão para não quebrar saves antigos.
- Novas classes de incidente podem falhar na importação do FFDec; preferir listas e flags em `Gameplay`/`Booth`/`BoothHall` em vez de criar muitas classes.

**Como testar**
- Jogar alguns dias sem zelador/eletricista e com lojas quebradas: deve aparecer aviso antes do incidente e o incidente deve ser raro.
- Construir as proteções (eletricista, gerador, seguro, extintor) e comparar a frequência de incidentes.
- Salvar e carregar durante um incidente ativo; carregar um save antigo e confirmar que nada quebra.
- Rodar 30 dias em 3x e conferir que não há incidente em cascata nem prejuízo impossível de recuperar.

---

### 9.11 – Personalização: fachadas, pisos, luz, paisagismo, móveis, comunicação visual e áreas de convivência

**O que já existe no jogo**
- `Floor.as` é o único visual de andar: MovieClip com `leftFloor`, `middleFloor`, `rightFloor` e `setWidth()`; os andares do jogo ficam em `Gameplay._floorList`/`addFloor`, salvos em `floorData` (`saveFloorData`/`loadFloorData`).
- Lojas usam `Booth` e corpos visuais com estados `Open`/`Close` (`Booth.body.gotoAndStop`), níveis de upgrade 1–3 e sprites `Booth*` já existentes; o Hall troca a aparência interna em `BoothHall.setDisplayEvent` (`hallBody.carShow`, `electronicExpo`, `liveConcert`, `orchestra`).
- O cenário externo e a iluminação são desenhados por `MainGameplay.drawSky` (faixas de horário), sem tema configurável.
- Existem filtros visuais prontos em `ShopFilter.as` (`setGrayScale`, `setGlowing`, `flashing`), câmera/rolagem em `MainGameplay.ScrollScreen`/`updateBackPosition`, botões de construção/upgrade no HUD e detalhes em `UI_BoothDetailInformation.as`/`UI_ParameterDetail.as`.
- **Não existe** personalização de fachada, piso, luz, paisagismo, móveis, comunicação visual nem áreas de convivência decoráveis. `FacilityTerrace` e `BoothHall` são instalações funcionais, não itens de decoração livres.

**O que muda**
- Adicionar **temas cosméticos** salvos em campos novos com padrão 0 (estilo clássico): acabamento de piso, fachada da loja, tema de luz interna, comunicação visual e decoração de circulação. Aplicar com `ColorTransform`/quadros já existentes dos MovieClips, sem alterar colisão, áreas de clique ou lógica de visitantes.
- Criar **espaços de convivência** apenas em posições livres do andar (bench, planta, fonte, placa), com ocupação verificada no mesmo modelo de posição das lojas; um item decorativo pode dar pequeno bônus de humor/popularidade, mas nunca bloqueia porta, corredor ou elevador.
- Cobrar pela aplicação/troca usando `addCash` e registrar no orçamento como despesa de investimento; guardar tudo no save com valores padrão e permitir desfazer antes de confirmar.
- Interface: entrar em um modo “Personalizar” a partir do painel de detalhes já existente (ou de um botão novo no HUD), cobrindo apenas o andar/loja selecionado e sem atrapalhar os botões de construção, câmera, velocidade e orçamento. Preferir painéis e botões `UI_*` já existentes; se for inevitável uma classe de UI nova, avisar antes.

**Etapas pequenas**
1. Criar os campos de estilo (piso, fachada, luz, comunicação, decoração) com padrão e salvar/carregar; ainda sem efeito visual.
2. Aplicar acabamento de piso em um andar de teste reutilizando `Floor`/`ColorTransform`; testar rolagem, `setWidth` e troca de andar.
3. Aplicar fachadas/cores em lojas existentes preservando `Open`/`Close`, quebrada e níveis de upgrade.
4. Adicionar espaços de convivência com verificação de colisão e caminho livre para visitantes.
5. Adicionar temas de luz e comunicação visual (placas com texto/ícone), garantindo legibilidade do HUD e das legendas.
6. Integrar compra, orçamento, salvamento e restauração do estilo clássico; revisar desempenho com muitos andares e lojas.

**Sprites necessários**
- Reutilizar: `Floor` (symbol1799), sprites `Booth*`/`Hall*`, `FacilityTerrace`, botões/painéis `UI_*`, `fxgoodrelation`/`fxbadrelation`.
- Faltam para a versão completa (registrar em `docs/SPRITES.md`): amostras/ícones de estilo (32x32), banco, planta, luminária, placa e fonte de convivência. Para a primeira versão, usar apenas `ColorTransform` + lista de nomes e sprites provisórios; avisar `PRECISO DO SPRITE` quando a arte for necessária.

**Riscos**
- Sobreposição visual errada, área de clique deslocada ou bloqueio de corredor por decoração.
- Aumentar o save com muitos estilos; guardar apenas ids pequenos e padrão.
- Filtros/cores em excesso prejudicam desempenho e legibilidade; aplicar no máximo um filtro por objeto.
- Novas classes de UI ou sprites importados pelo FFDec podem falhar; preferir dados e quadros já existentes.
- Poluição visual da interface; o modo de personalização deve ser discreto e reversível.

**Como testar**
- Aplicar cada estilo em lojas de andares diferentes e conferir rolagem, clique, construção, demolição e upgrade.
- Colocar decoração perto de porta, elevador e escada e confirmar que nenhum visitante trava ou some.
- Salvar/carregar com estilos aplicados, trocar de país e voltar; carregar save antigo e confirmar estilo clássico.
- Jogar em 1x, 2x e 3x com o shopping cheio e verificar que a personalização não altera a jogabilidade.

---

## Ordem recomendada e dependências

1. **9.7** primeiro: vira a base de horário para todos os outros itens.
2. **9.1** e **9.2** depois de 9.7: perfis e demanda usam horário, país, preço e popularidade.
3. **9.10** em seguida: finanças, preços e empréstimos precisam da demanda para ter efeito real.
4. **9.9** depois de 9.1/9.2/9.10: calendário, estações, reputação e marketing afetam perfis e vendas.
5. **9.5** pode entrar após 9.2: primeiro transformar a matriz `ComboList` em bônus explicáveis e numa enciclopédia; a sinergia “livraria + espaço cultural” ainda não existe na matriz e deve ser proposta como ampliação.
6. **9.4** depois de 9.2/9.5: circulação altera a escolha de loja e o alcance das sinergias.
7. **9.6** depois de 9.4: carro, metrô, ônibus, bicicleta e caminhada mudam a chegada e a distribuição dos visitantes.
8. **9.12** depois de 9.4/9.10: incidentes dependem de condições, circulação e finanças.
9. **9.11** por último (ou em paralelo leve): personalização precisa de colisão estável e do orçamento funcionando.

**Regras para todas as etapas**
- Cada item será entregue como mod em `mods/` quando o sistema de mods estiver pronto; se algum item exigir classe nova e isso não funcionar na importação do FFDec, avisar antes e propor a versão mais simples.
- Balancear sempre que possível em `DefaultSetting.as` e nas listas `*List.as`; não espalhar números mágicos.
- Todo campo novo de save precisa de valor padrão no carregamento.
- Reutilizar sprites; o que faltar entra em `docs/SPRITES.md` com a mensagem `PRECISO DO SPRITE`.

- 9.10 et.3 PENDENTE: UI (slider) para priceModifier por loja - o box do symbol nao tem campo; priceModifier ja e salvo/carregado (default 1 = preco normal) e a elasticidade ja age em getRealBoughtChance (2 - modifier, clamp 0.3-1.3).
