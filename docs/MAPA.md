# Mapa do código — Shop Empire 2

Levantamento feito sobre os scripts exportados pelo FFDec em `src/scripts/` (595 arquivos `.as`), sem alterar código. Os caminhos abaixo são relativos à raiz do projeto. Números de linha referem-se aos arquivos exportados atuais e podem mudar depois de edições.

## 1. Linguagem e organização

- **ActionScript 3**. Os arquivos usam `package`, `class ... extends ...`, `import flash.*` e o modelo de eventos do AS3 (`EventDispatcher`, `Event`).
- Classes do jogo ficam no pacote `Instance` (`src/scripts/Instance/`), eventos em `Instance.events` (`src/scripts/Instance/events/`), utilitários/UI de apoio em `Instance.ui` e listas de dados em `Instance.constant`.
- Os nomes **não estão ofuscados**: classes, métodos e a maioria das variáveis são legíveis. O FFDec gera nomes locais como `_loc1_`/`_loc2_`, então parte do código é verbosa, mas dá para ler a lógica.
- Há bibliotecas de terceiros (`fl/`, `greensock/`, `puffballPuzzles_fla/`) e sprites/objetos de linha do tempo em `ShopEmpire2_fla/` ou na raiz de `src/scripts/` (ex.: `BoothArcade.as`, `BoothSupermarket.as`, `UI_SaveGame.as` etc.).
- O projeto não tem um `.fla`: os MovieClips são montados na linha do tempo do SWF e muitos campos são preenchidos por instâncias do palco. Classes marcadas como `dynamic` dependem dessas instâncias.

## 2. Ponto de entrada e controle global

- **`src/scripts/ShopEmpire2_fla/MainTimeline.as`**: MovieClip raiz. No frame 1 registra o contexto, para e carrega o programa principal (`MainProgram_64` no palco). Também contém a chamada opcional de rastreamento HTTP para `track.g-bot.net` quando o SWF não roda em `file://`.
- **`src/scripts/ShopEmpire2_fla/MainProgram_64.as`**: controlador global (`public dynamic class`), com cerca de 2.600 linhas. Guarda referências permanentes:
  - `currentGameplay` / `MainGameplay`;
  - `MainMenuPage` (`UI_MainMenu`), `WorldMapPage` (`UI_WorldMap`), `countryData`, `cityUnlocked`;
  - `dayPass`, `playerName`, `tutorial`, `tips`, `transferCountdown`;
  - os `SharedObject` de save (`autoSaveData`, `saveData`, `achievementData`).
- Ponto de inicialização: método `frame1` (linha 2566 do arquivo), que cria os `SharedObject`, zera `dayPass = 1`, carrega `DefaultSetting` e registra os callbacks globais.
- Principais transições globais: `beginGame` (142), `backToMenu` (157), `createNewGameplay` (944), `startGame` (863), `ReturnToMainMenu`/`ReturnToWorldMap` (em `MainGameplay`), `ReadCommand` (926).
- **`src/scripts/Instance/ShopEmpireObject.as`** é apenas uma base mínima de MovieClip para objetos do jogo (`_world`, `Initialize`); **não** é o modelo de dados do jogador.

## 3. Loop principal

Não existe um único loop central; o jogo usa `Event.ENTER_FRAME` + eventos personalizados (`ShopGameEvent`).

1. **`Gameplay.Initialize`** (`src/scripts/Instance/Gameplay.as`, linha 423) registra três ouvintes `ENTER_FRAME`:
   - `UpdateGameTime` (427/1076): relógio, aparição de clientes, bandidos, eventos de horário;
   - `ScrollScreen` (428): rolagem da câmera;
   - `checkEscalatorCanClick` (432): clique em escadas rolantes.
2. A cada avanço de minuto, `UpdateGameTime` dispara `ShopGameEvent.UPDATE` (`"update"`).
3. **`MainGameplay.UpdateGame`** (`src/scripts/Instance/MainGameplay.as`, linha 1179) escuta `ShopGameEvent.UPDATE` no palco e executa a lógica por minuto: relógio visual, céu, som, tutoriais, missões, transferências entre países, atualização do país a cada 30 min, orçamento e `resetDay()` à meia-noite, autosave às 09:00.
4. **`MainProgram.checkFrame`** (123) é chamado via `ShopFrameEvent.ENTER_SOME_FRAME` para trocar páginas (menu, mapa, jogo); `countDownTutorial` roda em `ENTER_FRAME`.
5. Outros loops locais: `Visitor.WalkingCheck` (1391, `ENTER_FRAME` do cliente), `UISaveGame.updateSaveText` (154), animações de `Booth` e efeitos de `ShopGameEvent`/`ShopCommandEvent`.
6. Eventos de barramento em `src/scripts/Instance/events/`:
   - `ShopGameEvent.as`: `UPDATE`, `CHANGE_DAY`, `CASH_UPDATE`, `SPEED_CHANGE`, `BOOTH_CREATED`, `BOOTH_DESTROYED`, `POPULARITY_UPDATE`, `MISSION_*`, `ACHIEVEMENT_UNLOCKED`, `NEW_GAME`, `LOAD_GAME`, `START_GAME`, etc.;
   - `ShopFrameEvent.as`: troca de frame/página;
   - `ShopCommandEvent.as`: `RETURN_TO_WORLD_MAP`, `RETURN_TO_MAIN_MENU`.

## 4. Tempo, dias e calendário

- **Relógio:** `Gameplay._gameHour`, `_gameMinute`, `_gameSpeed` e `ctr`. Em `UpdateGameTime` (1076), `ctr += _gameSpeed`; ao atingir 9 acumulados avança um minuto; minutos viram horas e hora 24 vira 0. A velocidade é alterada por `MainGameplay.UpdateSpeed` (3245) e pelo botão de velocidade de `UI_GameInterface` (`initSpeedButton`/`UpdateSpeed`).
- **Início do dia:** o construtor de `MainGameplay` (154) define `gameHour = 9`, `gameMinute = 0`; a partida começa às 09:00.
- **Dias:** `theRoot.dayPass` fica em `MainProgram_64.as`. Em `Gameplay.resetDay` (4128), à meia-noite, o dia é fechado, e `theRoot.dayPass` é incrementado (junto com `transferCountdown`), disparando `ShopGameEvent.CHANGE_DAY`.
- **Exibição:** `UI_GameInterface.dayPassedText` (linha 75) recebe `"Day " + theRoot.dayPass` em `UI_GameInterface.UpdateSpeed` (270) e em `MainGameplay.changeDayCheck` (2596). O relógio visual é `GameInterface.gameClock` (horas/minutos sincronizados em `UpdateGame`).
- **Faixas de horário que afetam clientes:** em `UpdateGameTime` (1076), entre 10–12, 12–15, 15–18 e 18–21 a chance de visitante é calculada com pesos diferentes; às 22:00 `yourMallIsSafe = true`; às 00:00 aplica-se `nextDayPopularity`.
- **Não há estações, calendário mensal ou ano** no código atual. Só existe o contador inteiro `dayPass`. O `ROADMAP.md` prevê estações/calendário como recurso futuro.

## 5. Dinheiro

- **O dinheiro do país/partida fica em `Gameplay`**: campo `_cash`, getter `cash` (3794), setter `cash` (3788) que dispara `ShopGameEvent.CASH_UPDATE`. `MainGameplay` escuta `CASH_UPDATE` em `updateCash` (429) e atualiza a interface (`GameInterface.cash`).
- **Valor inicial:** o construtor de `MainGameplay` (linhas 172–175) define `gameplay.cash = 55000` quando `theRoot.cityUnlocked.length <= 1` (primeiro país). Os demais países usam os dados salvos/carregados em `countryData`/`gameplayData`.
- **Ganhos e gastos:**
  - `Gameplay.addCash` (3809): soma ao caixa; se receber um `Point`, cria o símbolo flutuante `CashSymbol`; valores negativos com o terceiro parâmetro entram em `cashSpent` (getter/setter 3799/3804). Sem `Point`, delega para `MainGameplay.addCash` (3787).
  - `Gameplay.addBonus` (3871): bônus com `BanditDropCoin`/`BanditDropBundle`.
  - Compras de construção, contratação, upgrades e manutenção passam por `Gameplay.buildProgress` (2480), `hireProgress` (2700), `Booth.upgradeBooth`/`completeUpgrade`, entre outros, e descontam via `addCash`.
- **Fechamento diário:** `Gameplay.resetDay` (4128) zera `_profit`, soma `revenue` das lojas em `_lastBoothReport`, gera `_lastStaffReport` (salários por tipo de funcionário), relatórios de construção/upgrade/contratação e desconta esses custos. `MainGameplay.UpdateGame` (00:00) chama `updateStatistic` e `gameplay.resetDay()`. A interface de orçamento é montada em `MainGameplay.initBudget` (2610).
- **Transferência entre países:** `MainProgram_64` guarda `transferData` e `transferCountdown`; `MainGameplay.UpdateGame` processa a transferência e `changeDayCheck`/`initInterface` habilitam `btnTransfer` quando há mais de um país e o contador está zerado.
- **Conquistas** têm armazenamento próprio (`achievementData` = `SE2_Achievement`) e verificação em `MainProgram.unlockAchievement` (2198), `announceAchievement` (2218), `initAchievement` (2264), `getAchievementCondition` (2286).

## 6. Lojas (booths)

- **Classe base:** `src/scripts/Instance/Booth.as`. Guarda visitantes, bandidos, nível, estado de quebrada/aberta, andar, funcionários, alarme, tempo de atendimento, capacidade, receita etc. Métodos importantes:
  - inicialização e ciclo de vida: `firstInit` (113), `removed` (132), `destroy` (535);
  - operação: `openTheDoor`/`CheckDoorOpen` (182/191), `closeTheDoor`/`CheckDoorClose` (316/325), `tick` (433, reage a `ShopGameEvent`), `checkAlarmDisfunction` (492), `checkIceCreamServe` (517), `needToRepair` (591);
  - progressão: `upgradeBooth` (377), `initFrame` (400), `completeUpgrade` (428);
  - estado/getters: `boothBroken` (596/622), `boothLevel` (657/669), `boothOpen`, `boothName`, `serveTime`, `maxCapacity`, `visitorVisit`, `revenue`, `extraContainer`, `technicianDuty`, `alarmTrigger`.
- **Tipos específicos** são classes separadas na raiz de `src/scripts/`, por exemplo `BoothArcade.as`, `BoothSupermarket.as` e `BoothHall.as` (este último com lógica adicional de hall, ~16 KB). Listas de tipos/dados ficam em `src/scripts/Instance/constant/BoothList.as` e correlatos.
- **Criação e remoção no mundo:** `Gameplay.addBooth` (2831), `boothOnDestroyed` (2985), `checkBoothRobbed` (1710), `buildProgress` (2480), `createBuildSymbol` (2407); `MainGameplay.buildBuilding` (2912), `BoothCreated` (3265), `BoothDestroyed` (3537), `BoothOnUpgrade` (737), `BoothMenuAppear` (3006), `cancelBuildBuilding` (2962). A colocação no cenário é feita via `Gameplay` + `MainGameplay` com objetos de cena/biblioteca (`BuildSymbol`, `Booth*`).
- **Operação e clientes:** `Visitor.searchBoothOf` (954), `checkBoothCondition` (1013), `checkBoothBroken` (1774), `enterBoothCheck` (1845), `EnterTheBooth` (3255), `enterBooth` (3296), `exitBooth` (3355), `visitingProgress` (1919), `getRealBoughtChance` (2159), `getPriceOf` (2175), `payTime` (1849), e verificações específicas `checkOnTerrace`, `checkOnSupermarket`, `checkOnIceCream`, `checkOnCafe`, `checkOnAtm`, `checkOnHall` (2187–2712).
- **Fechamento/relatório:** a receita e as visitas do dia ficam em `Booth.revenue`/`visitorVisit` e são lidas por `Gameplay.resetDay` (4128).

## 7. Clientes, visitantes especiais, bandidos e funcionários

- **Visitantes comuns:** `src/scripts/Instance/Visitor.as` (~3.680 linhas) é a máquina de estados/IA do cliente. Principais métodos: `setFavoriteList` (198), `updateNextDayPopularity` (395), `initDestinationList` (519), `searchDestination` (566), `searchTerrace` (725), `checkMood` (799), `searchATM` (841), `searchBoothOf` (954), `searchRestRoom` (1109), `throwTrashProgress` (1188), `worldTimeCheck` (1227), `randomActionWhenNoTarget` (1263), `WalkingCheck` (1391, `ENTER_FRAME`), `meetFriendCheck` (1480), `enterBoothCheck` (1845), `payTime` (1849), `visitingProgress` (1919), `checkElectricityProblem` (3021), `checkIdle` (3054), `moodManipulation` (3161), `EnterTheBooth`/`enterBooth`/`exitBooth` (3255/3296/3355), `CheckRestroomDestination` (3428).
- **Spawn e chance:** `Gameplay.UpdateGameTime` (1076) calcula `_chanceVisitorAppear` a cada minuto conforme a faixa horária, popularidade, `maxVisitor`, visitantes atuais e se o hall está aberto; chama `createRandomVisitor` (1357), `addVisitor` (1480), `createBandit` (1450), `checkSpecialVisitor` e `checkAlarm`. `Gameplay.loadMaxVisitor` e as listas `_visitorList`, `_visitorVillainList`, `_visitorSpecialList` ficam em `Gameplay.as`.
- **Visitantes especiais e vilões:** `VillainVisitor.as`, `Bandit.as`, `BanditPro.as`, `FlyingBandit.as`, `Ninja.as`; requisitos em `Gameplay.checkSpecialVisitorAvailable` (1210); textos/listas em `constant/SpecialVisitorConversation.as`, `VisitorList.as`, `ConversationList.as`. `MainProgram` salva/restaura `specialVisitorData`, `villainCaptured`, `banditCaptured` etc. (ver seção de save).
- **Popularidade e humor:** `Gameplay` mantém `_popularity`, `_nextDayPopularity`, `_boothPopularity`, `_visitorPopularity`; getters/setters e cálculo em `Gameplay.as` (3920–4020), incluindo `countAverageMood` (3947), `countSecurityEffectivity` (3964), `countJanitorEffectivity` (3978), `countElectricianEffectivity` (3992), `countEntertainerEffectivity` (4006). À meia-noite (`UpdateGameTime`) `popularity += nextDayPopularity` e `nextDayPopularity` zera.
- **Funcionários:** classes `Employee.as`, `StaffJanitor.as`, `StaffElectrician.as`, `StaffSecurity.as`, `StaffEntertainer.as`; criação em `Gameplay.addStaff` (3128), `hireProgress` (2700), `createHireSymbol` (2426); `MainGameplay.hireStaff` (2937) e `cancelHireStaff` (2972). Eles interagem com `Visitor` (limpeza, eletricidade, segurança, entretenimento) e com `Booth`. Funcionários são instanciados a partir de `_janitorList`, `_electricianList`, `_securityList`, `_entertainerList` em `Gameplay`.

## 8. Save / load

- **Tecnologia:** `flash.net.SharedObject`, gerenciado por `MainProgram_64.as`.
  - `autoSaveData = SharedObject.getLocal("SE2_AutoSave")`;
  - `saveData` = slots `SE2_Save0`, `SE2_Save1`, `SE2_Save2` (3 slots manuais);
  - `achievementData = SharedObject.getLocal("SE2_Achievement")`.
- **Salvar (`MainProgram.saveGame`, linha 949):**
  - recebe o índice do slot; índice `-1` (ou ausente em `saveData`) usa `autoSaveData` (autosave);
  - grava `playerName`, `saveTime`, `dayPass`, `gameHour`, `gameMinute`, `cityUnlocked`, `transferCountdown`, `tipsGain`, `newTips`, `tutorialShown`, `cameraShown`, `transferData` (ou `null`);
  - grava `gameplayData[country]` com `upgradeData`, `floorData`, `basementData`, `boothData`, `facilityData`, `pillarData`, `staffData`, além de `totalBanditCaptured`, `totalVillainCaptured`, `banditCaptured`, `villainCaptured`, `mission`, `crime`, `yourMallIsSafe`, `missionVar`;
  - chama os helpers `saveTutorialData`, `savePopularity`, `saveExtraUpgradeData`, `saveFloorData`, `savePillarData`, `saveBoothData`, `saveFacilityData`, `saveHallData`, `saveStaffData`, `saveVisitorData`, `saveSpecialVisitorData`, `saveCashData`; repete o processo para os demais países guardados em `countryData`;
  - os dados são gravados no `SharedObject` correspondente; `autoSaveData` é usado pelo autosave de 09:00 em `MainGameplay.UpdateGame`.
- **Carregar (`MainProgram.loadGame`, linha 1410):**
  - confere `data.playerName`; restaura dados globais (`playerName`, `dayPass`, `cityUnlocked`, tutoriais, `transferCountdown` com default `0` se ausente, `transferData`, etc.);
  - chama `loadGameplay` (1480), `loadSpecialVisitorData` (1516), `loadExtraUpgrade` (1534), `loadFloorData` (1549), `loadEmptySpace` (1991), `loadPillarData` (1927), `loadBoothData` (1593), `loadFacilityData` (1668), `loadHallData` (1763), `loadStaffData` (1947), `loadCashData` (2013);
  - `removeEmptyList` (1649), `resetData` (2094), `dataIsExist` (2101), `numberCountryData` (2125) apoiam a restauração.
- **Interface de save manual:** `src/scripts/UISaveGame.as`. `slotOnClick` (124) trata slot; `saveTheGame` (146) chama `theRoot.saveGame(param1)`; `updateSaveText` (154) atualiza o texto; `revealWarning` (165) abre `UI_ConfirmationOnOverwrite`; `confirmationSave` (188) confirma. Outros diálogos: `UI_ConfirmationOnExit.as`, `UI_ConfirmationOnLoad.as`, `UI_ConfirmationOnOverwrite.as`.
- **Autosave:** `MainGameplay.UpdateGame` (1179) chama `theRoot.saveGame(-1)` às 09:00. `MainProgram.frame1` configura os slots no início do SWF.
- **Compatibilidade:** os loaders já usam defaults para campos ausentes (ex.: `transferCountdown` ausente vira `0` em `loadGame`), e `dataIsExist`/`resetData` tratam saves vazios/antigos. Qualquer campo novo de mod deve seguir esse padrão.

## 9. Interface

- **Menu principal:** `src/scripts/Instance/UI_MainMenu.as` (`btnNewGameOnClick` 352, `btnLoadGameOnClick` 378, `confirmName` 446, `BeginGame` 465, `beginLoadGame` 480, `StartGame` 491, `btnOptionOnClick` etc.). Contém o diálogo de nome (`UI_BarInputDialog`, `InputDialogAddListener` 438).
- **Mapa-múndi/seleção de país:** `src/scripts/Instance/UI_WorldMap.as` (`Initialize` 128, `btnCountryOnClick` 238, `StartGame` 231, `cityUnlocked` 381/399, `revealLandmark` 363).
- **HUD da partida:** `src/scripts/Instance/UI_GameInterface.as` — botões de velocidade/detalhe, `dayPassedText`, `gameClock`, `popularityMeter`, `btnTransfer`, minimapa e painéis de detalhe (booth/visitante/funcionário). `src/scripts/UI_MainGameplay.as` contém a classe de suporte da interface de gameplay (instanciada como `UI_MainGameplay` no palco); `MainGameplay` é o controlador que liga os botões/eventos (`initInterface` 2564, `initBudget` 2610, `BoothMenuAppear` 3006, `VisitorMenuAppear` 3056, `addMenuDialog` 3093, `detailShown` 3115).
- **Painéis e componentes:** `UI_Minimap.as`, `UI_ParameterDetail.as`, `UI_CCTV.as` / `ui/ShopEmpireCCTV.as`, `UI_MoveStaff.as`, `UI_Clock.as`, `ui/TabBar.as`, `ui/SliderBar.as`, `ui/ToggleButton.as`, `ui/SectorPanel.as`, `ui/DialogBox.as`, `ui/TutorialText.as`, além de `UI_Button*`/`UI_SectorButtonShop` e `Popup`/`Notice.as` na raiz de `src/scripts/`.
- **Tutoriais e ajuda:** `MainGameplay.TutorialManagement` (1279), `setNewTutor` (1618), `MainProgram.saveTutorialData`; dados em `Instance/constant/Tutorial.as`; `MainProgram.tips`, `TipsList.as`.
- **Missões e conquistas:** `MainGameplay.MissionManagement` (1828), `checkCurrentMission` (1875), `changeCurrentMission` (1998), `checkMissionSucceed` (2032), `successCurrentMission` (2043); lista em `Instance/constant/MissionList.as`; página `Instance/AchievementPage.as` e `Instance/constant/AchievementList.as`; `MainProgram.unlockAchievement`.
- **Áudio/opções:** `MainProgram` (`bgmVolume`, `sfxVolume`, `playSound` 2169, `playBGM` 2176), `UI_MainMenu.setMute`/`setUnmute` (204/219), `BGMList.as`, classes `BGM*`/`SFX*`.

## 10. O que está incerto ou depende do SWF

- **Linha do tempo/binários:** como não há `.fla`, a montagem visual de vários MovieClips e os nomes de instâncias do palco só existem no SWF original. Classes `dynamic` (ex.: `MainProgram_64`, `UISaveGame`, `UI_MainGameplay`) dependem dessas instâncias; alterações que criem/removam símbolos no palco exigem cuidado ou edição no FFDec.
- **Código de frame:** alguns scripts ficam em frames de MovieClip (por exemplo `UISaveGame.frame1`, preloaders `Preloader_1.as`/`Preloader_9.as`). A lógica exata de inicialização de símbolos de linha do tempo não aparece em métodos convencionais.
- **Nomes locais:** o FFDec exporta variáveis locais como `_loc1_`, `_loc2_`, etc.; a lógica foi lida, mas nomes semânticos internos de alguns cálculos (ex.: pesos de faixa horária, campos de relatórios) podem exigir leitura pontual do arquivo.
- **Estrutura completa dos saves:** o mapa lista os helpers e campos de topo confirmados em `saveGame`/`loadGame`; o formato interno detalhado de cada helper (`saveBoothData`, `saveFloorData`, etc.) não foi esgotado neste levantamento e deve ser consultado antes de adicionar campos.
- **Valores de balanceamento:** estão espalhados por `Gameplay.as`, `MainGameplay.as`, `Visitor.as`, `constant/*.as` e métodos específicos de lojas/funcionários (ex.: `55000` em `MainGameplay`, pesos de chance em `UpdateGameTime`, tempos de `Booth`/`Visitor`). Não há um único bloco de configuração central hoje; o `ROADMAP.md` pede que valores novos fiquem juntos quando possível.
- **Internacionalização/textos:** muitos textos vêm de `constant/*List.as` e de campos de texto do palco; não foi verificado se todo o jogo está em inglês ou se há suporte a outros idiomas.
- **Rastreamento:** `MainTimeline.as` contém chamada a `track.g-bot.net` condicionada a não estar em `file://`; é código original do jogo, não faz parte da lógica de gameplay.

## 11. Referência rápida para os recursos do ROADMAP

- **Dificuldade (menos dinheiro inicial, custos maiores):** dinheiro inicial em `MainGameplay` construtor (linhas 172–175); custos de construção/contratação/upgrade em `Gameplay.buildProgress`/`hireProgress`, `Booth.upgradeBooth` e listas `constant/`; valores de manutenção em `Booth`/`Employee`.
- **Calendário/estações:** `dayPass` em `MainProgram_64.as`, incremento em `Gameplay.resetDay` (4128), evento `CHANGE_DAY`, exibição em `UI_GameInterface.dayPassedText` / `MainGameplay.changeDayCheck` (2596). Hoje não existe mês/estação.
- **Procura por tipo de loja:** chance de visitante em `Gameplay.UpdateGameTime` (1076), popularidade em `Gameplay` (3920–4020), IA de destino em `Visitor.initDestinationList`/`searchDestination`, tipos em `Booth*`/`BoothList.as`.
- **Eventos aleatórios:** ponto natural é `UpdateGameTime` (1076), que já sorteia visitantes, bandidos e visitantes especiais a cada minuto; efeitos podem usar `ShopGameEvent`/`Gameplay` e listas em `constant/`.
- **Metas e conquistas:** `MainGameplay.MissionManagement` (1828), `MainProgram.unlockAchievement`/`initAchievement`/`getAchievementCondition`, `AchievementList.as`/`MissionList.as`.
- **Salvar estação e eventos:** campos novos em `MainProgram.saveGame`/`loadGame` e helpers correspondentes, com default nos loaders para compatibilidade.
- **Novas lojas e andares:** `Booth.as` e subclasses `Booth*`, `Gameplay.addBooth`/`addFloor`/`countFloor`, `MainGameplay.buildBuilding`; sprites/frames de linha do tempo são a dependência visual (ver `docs/SPRITES.md`).
