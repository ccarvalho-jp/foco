# Design — MVP Foco

Atualizado em: 2026-12-10
Feature: `mvp`
Status: especificação (Gate 1)

## Contexto arquitetural

Projeto novo, sem código de aplicação. É um app **Flutter Android-only**,
offline-first, sem backend. A arquitetura precisa suportar: persistência local
reativa, regras de tempo determinísticas (semana, streak, atraso), um Pomodoro que
sobrevive a background/kill, agendamento/reagendamento de notificações e alarmes, e
um bucket "Sem disciplina". Toda a lógica de negócio vive no domínio, testável com
relógio falso e SQLite in-memory.

## Problema a resolver

Evitar: estado velho de atraso, streak errado por fuso, sessões de foco perdidas ao
mandar o app para segundo plano, lembretes que não disparam (ou disparam em
duplicidade), e tarefas sumindo ao excluir uma disciplina. Ao mesmo tempo, manter o
MVP simples: sem rede, sem conta, sem servidor.

## Opções consideradas

### Estado / DI

- **A — `setState` + `ChangeNotifier`:** simples, mas escala mal e dificulta testar.
- **B — BLoC/Cubit:** bom para fluxos complexos (Pomodoro), mais cerimônia.
- **C — Riverpod (providers explícitos, sem codegen):** testável, DI por provider,
  integra bem com streams do Drift e com override em testes.

**Decisão:** C (Riverpod). Trade-off: um pouco mais de boilerplate que codegen;
ganho em clareza e testabilidade.

### Camada de dados

- **A — `sqflite` cru:** controle total, migrações e queries manuais.
- **B — Drift + SQLite:** type-safe, reativo (`watch`), migrações versionadas,
  funciona in-memory nos testes.
- **C — `hive`/key-value:** rápido, mas ruim para consultas/agregações da semana.

**Decisão:** B (Drift). Trade-off: precisa de `build_runner` e do índice único
parcial validado cedo.

### Identificadores

- **A — `INTEGER AUTOINCREMENT`:** simples, mas ruim para eventual sync v2.
- **B — UUID v4 (`TEXT`):** estável entre dispositivos e sem colisão em import v2.

**Decisão:** B (UUID v4 via pacote `uuid`). Trade-off: chaves maiores.

### Notificações e alarmes

- **A — `android_alarm_manager_plus` + TTS manual:** mais peças para juntar.
- **B — `flutter_local_notifications` com `zonedSchedule`:** agendamento por fuso,
  modos exato/inexato, boot receiver e cancelamento por ID.

**Decisão:** B. Trade-off: comportamento de exact alarm varia por OEM/versão.

### Pomodoro em background

- **A — `Timer` só no processo:** morre ao matar o app (viola o requisito).
- **B — Timestamp persistido + recálculo no resume:** sobrevive a kill, mas não
  mantém notificação “viva” nem entrega a fase em background.
- **C — B + `flutter_foreground_task` (foreground service):** sobrevive a
  background, notificação contínua com ações.

**Decisão:** C. Trade-off: complexidade nativa e variação por fabricante.

### Domínio vs. tabelas

- **A — Usar as classes geradas pelo Drift como domínio:** menos código.
- **B — Entidades de domínio `freezed` + mappers:** domínio testável e
  desacoplado; mais mapeamento.

**Decisão:** B. Trade-off: manter mappers; ganho em testes e evolução.

## Arquitetura da solução

### Estrutura de pastas prevista

```
lib/
  main.dart
  app/
    app.dart                 # MaterialApp.router + tema
    router.dart              # GoRouter + StatefulShellRoute (abas)
    theme/
      tokens.dart            # cores, tipografia, espaçamento, raios
      theme.dart             # ColorScheme M3 claro/escuro
  core/
    clock.dart               # provider do Clock (package:clock)
    time/
      week_window.dart       # janela seg→dom no fuso local
      local_date.dart        # data local (yyyy-MM-dd) e chaves de dia
      tz.dart                # inicialização do timezone (Fortaleza)
    ids.dart                 # geração de UUID
    errors.dart              # erros de domínio (SESSION_ALREADY_ACTIVE, ...)
  data/
    db/
      database.dart          # AppDatabase (Drift) + migrations
      tables/                # disciplines, tasks, study_sessions, pomodoro_state, settings
      daos/                  # consultas e agregações
      converters/            # enums <-> TEXT, DateTime <-> epoch
    repositories/            # implementações dos repositórios
    notifications/
      notification_service.dart
      reminder_scheduler.dart
      permission.dart
  domain/
    entities/                # freezed: Discipline, Task, StudySession, Settings, PomodoroSession, WeeklyStats...
    repositories/            # interfaces
    usecases/                # casos de uso por regra
    services/                # ordering, streak, week, stats, pomodoro_machine
  features/
    tasks/ disciplines/ pomodoro/ progress/ settings/   # presentation (screens, widgets, providers)
  dev/
    seeder.dart              # só debug / --dart-define=SEED=true
android/
  app/src/main/AndroidManifest.xml   # permissões, receivers
test/
  unit/ widget/ golden/ fixtures/
integration_test/
```

### Componentes novos

| Componente | Camada | Responsabilidade |
|---|---|---|
| `AppDatabase` | data | Drift, tabelas, migrations, DAOs |
| `DisciplineRepository` | data | CRUD e contagem de pendentes |
| `TaskRepository` | data | CRUD, status, stream ordenado |
| `StudySessionRepository` | data | gravação e agregações por janela |
| `SettingsRepository` | data | meta, tempos, lembretes, flags |
| `PomodoroRepository` | data | estado único do timer |
| `ordering` service | domain | ordenação/atraso (RN3.3) |
| `week` service | domain | janela seg→dom e data local (R10) |
| `streak` service | domain | dias consecutivos (RN3.9) |
| `stats` service | domain | minutos por disciplina/tarefas concluídas |
| `pomodoro_machine` | domain | máquina de estados + recuperação (RN3.5) |
| `ReminderScheduler` | data | agendar/cancelar/reagendar (RN3.4) |
| `NotificationService` | data | permissão, exact/inexato, IDs |
| `DevSeeder` | dev | dados de demonstração (debug/SEED) |

### Fluxo de dados

```
UI (widget) → Riverpod provider → use case → repositório (interface)
                                            ↘ Drift DAO → SQLite
Drift (watch) ─▶ StreamProvider ─▶ rebuild da UI
Pomodoro: UI → pomodoro_machine → PomodoroRepository (persiste) + foreground service
Lembretes: task upsert/status → ReminderScheduler → NotificationService → OS
```

## Modelo de dados (Drift)

Todas as datas são armazenadas como instantes UTC (Drift `INTEGER`, unix
timestamp) e renderizadas no fuso local. `local_date` é a data local
(`yyyy-MM-dd`) calculada com o fuso do app no momento da escrita.

> **Trade-off (`local_date`):** gravar a data local na escrita permite agregação
> rápida por dia (SQL) para streak e semana, mas fica "presa" ao fuso vigente no
> momento do registro. Uma mudança de fuso **não reescreve** o histórico — as
> sessões antigas mantêm a data com que foram registradas. Aceitável no MVP (alvo
> `America/Fortaleza`); documentado para eventual revisão em v2.

### `disciplines`

| Coluna | Tipo | Regras |
|---|---|---|
| id | TEXT | PK (UUID) |
| name | TEXT | NOT NULL, 1–60 chars |
| color | INTEGER | NOT NULL (ARGB da paleta) |
| teacher | TEXT | NULL, 0–80 chars |
| created_at | INTEGER | NOT NULL |
| updated_at | INTEGER | NOT NULL |

Índice: `(name)`. Sem `UNIQUE(name)` (duplicado permitido com aviso na UI).

### `tasks`

| Coluna | Tipo | Regras |
|---|---|---|
| id | TEXT | PK (UUID) |
| discipline_id | TEXT | NULL, FK `disciplines(id)` **ON DELETE SET NULL** |
| title | TEXT | NOT NULL, 1–120 chars |
| due_at | INTEGER | **NULL (epoch)** — prazo opcional; NULL = "sem prazo" |
| priority | TEXT | NOT NULL (`LOW`/`MEDIUM`/`HIGH`), default `MEDIUM` |
| status | TEXT | NOT NULL (`PENDING`/`IN_PROGRESS`/`DONE`), default `PENDING` |
| completed_at | INTEGER | NULL (preenchido quando `DONE`) |
| created_at | INTEGER | NOT NULL |
| updated_at | INTEGER | NOT NULL |

Índices: `(due_at)`, `(status)`, `(discipline_id)`.

### `study_sessions`

| Coluna | Tipo | Regras |
|---|---|---|
| id | TEXT | PK (UUID) |
| discipline_id | TEXT | NULL, FK `disciplines(id)` **ON DELETE SET NULL** |
| started_at | INTEGER | NOT NULL (início da fase de foco) |
| ended_at | INTEGER | NOT NULL (conclusão) |
| minutes | INTEGER | NOT NULL, > 0 (= `focusMinutes` da fase) |
| local_date | TEXT | NOT NULL (`yyyy-MM-dd` no fuso do app) |
| created_at | INTEGER | NOT NULL |

Índices: `(local_date)`, `(ended_at)`, `(discipline_id)`.

### `pomodoro_state` (no máximo uma linha)

| Coluna | Tipo | Regras |
|---|---|---|
| id | INTEGER | PK `CHECK (id = 1)` — garante no máximo uma sessão |
| discipline_id | TEXT | NULL (FK lógica; "Sem disciplina" se nulo) |
| phase | TEXT | NOT NULL (`FOCUS`/`BREAK`) |
| status | TEXT | NOT NULL (`RUNNING`/`PAUSED`) |
| planned_minutes | INTEGER | NOT NULL (> 0) |
| phase_started_at | INTEGER | NOT NULL |
| last_resumed_at | INTEGER | NULL (instante da última retomada) |
| accumulated_seconds | INTEGER | NOT NULL, default 0 |
| updated_at | INTEGER | NOT NULL |

Existência de linha = sessão ativa. Inserir com a linha presente falha →
`SESSION_ALREADY_ACTIVE`. Concluir/cancelar **remove** a linha. `CHECK (id = 1)`
impõe "uma sessão ativa por vez" no banco (RN3.5).

> Alternativa avaliada: tabela multi-linha com índice único parcial
> (`CREATE UNIQUE INDEX ... WHERE active = 1`). A linha única com `CHECK` é mais
> simples e igualmente íntegra.

### `settings` (linha única, `CHECK (id = 1)`)

| Coluna | Tipo | Regras |
|---|---|---|
| id | INTEGER | PK `CHECK (id = 1)` |
| weekly_goal_minutes | INTEGER | NULL (nulo = sem meta) |
| focus_minutes | INTEGER | NOT NULL, default 25 |
| break_minutes | INTEGER | NOT NULL, default 5 |
| remind_day_before | INTEGER | NOT NULL bool, default 1 |
| remind_hour_before | INTEGER | NOT NULL bool, default 1 |
| day_before_offset_minutes | INTEGER | NOT NULL, default 1440 |
| hour_before_offset_minutes | INTEGER | NOT NULL, default 60 |
| notifications_enabled | INTEGER | NOT NULL bool, espelha a permissão concedida |
| last_celebrated_week_start | INTEGER | NULL (epoch do início da semana já comemorada) |
| updated_at | INTEGER | NOT NULL |

## Entidades de domínio (freezed)

`Discipline`, `Task` (com `isOverdue` computado em serviço), `StudySession`,
`PomodoroSession` (+ `PomodoroPhase`, `PomodoroStatus`), `Settings`, `WeekWindow`,
`WeeklyStats { minutesByDiscipline, completedTasks, streakDays, goalMinutes,
progressRatio }`, `DisciplineMinutes { disciplineId?, label, minutes }`.
Enums `Priority`, `TaskStatus`.

## Casos de uso e repositórios

| Caso de uso | Regra | Depende de |
|---|---|---|
| `WatchDisciplines` / `CreateDiscipline` / `UpdateDiscipline` | RN3.1 | DisciplineRepository |
| `DeleteDiscipline(id, {required confirmPending})` | RN3.8 | DisciplineRepository, TaskRepository |
| `WatchTaskList(filter)` | RN3.2/RN3.3 | TaskRepository + ordering |
| `CreateTask` / `UpdateTask` / `ChangeTaskStatus` / `DeleteTask` | RN3.2 | TaskRepository + ReminderScheduler |
| `StartSession` / `Pause` / `Resume` / `CompletePhase` / `Cancel` / `RecoverActive` | RN3.5 | PomodoroRepository, StudySessionRepository |
| `SetWeeklyGoal` / `WatchWeeklyProgress` | RN3.6 | SettingsRepository, StudySessionRepository |
| `WatchWeeklyStats` | RN3.9 | StudySessionRepository, TaskRepository |
| `UpdateSettings` / `UpdatePomodoroDurations` | RN3.4/RN3.5 | SettingsRepository |
| `ScheduleTaskReminders` / `CancelTaskReminders` / `RescheduleAll` | RN3.4 | ReminderScheduler |

Cada caso de uso recebe o `Clock` e o `Tz` (via provider) e devolve `Result`/
exceções de domínio tipadas (`errors.dart`).

## Máquina de estados do Pomodoro

```
                 start(discipline)
IDLE ─────────────────────────────▶ FOCUS_RUNNING ⇄ FOCUS_PAUSED
                                        │ complete (registra StudySession)
                                        ▼
                                   BREAK_RUNNING ⇄ BREAK_PAUSED
                                        │ complete / skipBreak
                                        ▼
IDLE ◀────────────── COMPLETED/IDLE cycle          CANCELLED (qualquer fase)
```

Transições e efeitos:

| De | Evento | Para | Efeito |
|---|---|---|---|
| IDLE | start | FOCUS_RUNNING | cria linha em `pomodoro_state`; inicia foreground service |
| FOCUS_RUNNING | pause | FOCUS_PAUSED | `accumulated += now − last_resumed_at` |
| FOCUS_PAUSED | resume | FOCUS_RUNNING | `last_resumed_at = now` |
| FOCUS_RUNNING | tick ≥ planned | BREAK_RUNNING | **grava `StudySession`**; `phase=BREAK`; notifica |
| BREAK_* | tick ≥ planned / skip | IDLE | remove linha; encerra service |
| qualquer | cancel | IDLE | remove linha; sem `StudySession`; encerra service |

**Recuperação** (`RecoverActive`): ao iniciar o app/provider, se houver linha em
`pomodoro_state`:

```
running: remaining = planned − accumulated − (now − last_resumed_at)
paused : remaining = planned − accumulated
se remaining ≤ 0 → conclui a fase (foco grava sessão) e segue a transição
```

A lógica de tempo é um **helper único** (`pomodoro_machine`), testado com relógio
falso, usado tanto pelo timer da UI quanto pela recuperação e pelo service.

## Notificações e alarmes (RN3.4)

- `NotificationService` encapsula `flutter_local_notifications` com canal próprio
  e `zonedSchedule` no fuso local.
- ID determinístico: `notificationId = hash(taskId, kind)` (`kind` ∈
  {`DAY_BEFORE`, `HOUR_BEFORE`}), permitindo cancelar/substituir sem duplicar.
- Modo de alarme: tenta `AndroidScheduleMode.exactAllowWhileIdle`; se o SO negar
  (`canScheduleExactAlarms == false`), usa `inexactAllowWhileIdle`. Falha de
  exact não interrompe o agendamento.
- `ReminderScheduler.scheduleForTask(task)`:
  1. Cancela IDs da tarefa.
  2. Se `status == DONE`, `dueAt` nulo ou `dueAt` no passado → não agenda.
  3. Monta gatilhos `dueAt − offset` (1 dia/1 h) respeitando toggles e só com
     instante futuro.
  4. Agenda via `NotificationService`.
- `ReminderScheduler.rescheduleAll()`: cancela tudo da app e re-agenda a partir de
  todas as tarefas não concluídas com prazo futuro.
- Gatilhos de reagendamento: start do app, CRUD/status de tarefa, permissão
  concedida, `BOOT_COMPLETED`, `ACTION_TIMEZONE_CHANGED`.
- **Android manifest:** `POST_NOTIFICATIONS`, `SCHEDULE_EXACT_ALARM` +
  `USE_EXACT_ALARM` (com justificativa), `RECEIVE_BOOT_COMPLETED`,
  `FOREGROUND_SERVICE` + `FOREGROUND_SERVICE_SPECIAL_USE` (ou tipo adequado);
  `ScheduledNotificationBootReceiver` do plugin + um `TimezoneChangedReceiver`
  próprio que chama `rescheduleAll()`.
- **Sem permissão (`POST_NOTIFICATIONS` negada):** `notifications_enabled = 0`,
  nada é agendado; a lista de tarefas mostra a faixa in-app (ver UI). Conceder a
  permissão dispara `rescheduleAll()`.

## Overdue, semana e streak

- **Overdue (RN3.3):** derivado na leitura — `dueAt != null && dueAt <
  clock.now() && status != DONE`. Tarefa sem prazo nunca é atrasada. Sem coluna de
  atraso; a UI reage ao relógio (um `Ticker` leve na lista ou recomputação ao
  abrir/focar). Ordenação: atrasadas → com prazo (por `dueAt`) → sem prazo → concluídas.
- **Semana (R10):** `WeekWindow.of(now, tz)` → `[mondayStart, nextMondayStart)`
  no fuso local. Usado por meta, estatísticas e rótulo "Semana de X–Y".
- **Streak (RN3.9):** a partir de `SELECT DISTINCT local_date FROM
  study_sessions`, ancora em hoje (ou ontem se hoje não tem sessão) e conta para
  trás. Implementado em `streak` service com teste de borda (hoje sem sessão,
  buraco de um dia, virada de mês/ano).
- **"Sem disciplina" (RN3.8/R11):** `discipline_id = NULL`; agrupado com rótulo
  "Sem disciplina" nas estatísticas e com lombada cinza na lista.

## Offline-first

- Nenhum cliente HTTP de domínio; nenhuma feature de rede no MVP.
- Dados lidos por streams do Drift; abertura do app não espera rede.
- `android:usesCleartextTraffic` irrelevante; sem permissão `INTERNET` na
  aplicação (o Android pode injetar em debug; documentar).

## UI/UX — direção e tokens (fonte: draft Front #3, revisado)

**Direção:** "papel e tinta" — caderno de estudo, não painel corporativo.

1. **Propósito:** mostrar o que vence primeiro e quanto tempo real foi estudado
   por disciplina, offline.
2. **Público:** estudante com várias disciplinas, no celular.
3. **Tom:** calmo, exato, um pouco acolhedor.
4. **Momento memorável:** a barra da meta batida e a sequência de dias (streak).
5. **Assinatura:** "lombada" de cor (tick 4 dp) por disciplina em cada linha; a cor
   identifica a disciplina (RN3.1).

**Anti-slop (proibido):** gradiente roxo/azul, glassmorphism, card-em-card, emoji
como ícone, label em CAIXA ALTA com tracking, headline de saudação, sombra
decorativa, animação em loop.

**Navegação (GoRouter + `StatefulShellRoute`), 4 abas + Ajustes no AppBar:**

- `Hoje` (`/tarefas`, inicial): lista única com atrasadas no topo, depois hoje,
  semana; filtro por disciplina/status.
- `Disciplinas` (`/disciplinas`, `/disciplinas/:id`): CRUD; detalhe com tarefas e
  minutos da semana; exclusão com confirmação (RN3.8).
- `Estudar` (`/pomodoro`): escolha de disciplina; anel de tempo.
- `Progresso` (`/progresso`): meta, minutos por disciplina, tarefas concluídas,
  streak.
- `Ajustes` (`/configuracoes`, `/configuracoes/lembretes`): tempos, meta,
  lembretes, sobre.

**Tokens (Material 3, ponto de partida — validar no gate de design):**

- **Cor:** neutros quentes "papel" (surface `#FAF7F2`/`#F2EDE6`, hairline ~8%);
  **um acento** terracota-tinta `#B4451E`; semânticas: atraso `#B3261E`,
  sucesso `#3F7A46`, atenção `#8A6100`; paleta fixa de 8 cores de disciplina
  (dessaturadas). Tema escuro por passos de superfície + hairline, sem sombra.
- **Tipografia:** no M1, fonte de UI do sistema com `tabular-nums` (sem download de
  fontes no scaffold). **IBM Plex Sans + IBM Plex Mono empacotadas** entram no
  refinamento de design (M6). Pesos 400/500/600; escala 28/22/18/16/14/12;
  sentence case; números alinhados à direita.
- **Grid:** 4 dp; espaçamento 4/8/12/16/24/32; linha de lista ≥56 dp; padding de
  card 16.
- **Raio:** aninhado (interno = externo − padding, mín. 4); controles 10, cards 14.
- **Ícones:** um conjunto outline, stroke uniforme; 18 dp inline, 24 dp navegação;
  nunca emoji.

**Estados por tela:**

| Tela | loading | empty | error | partial | success | permission |
|---|---|---|---|---|---|---|
| Hoje | skeleton de linhas | "Nenhuma tarefa. Toque em + para adicionar." | faixa "Não foi possível carregar" + tentar de novo | dados locais + banner | lista ordenada | faixa de lembretes (abaixo) |
| Disciplinas | skeleton | "Cadastre sua primeira disciplina." | faixa + retry | — | linhas com lombada | — |
| Estudar | — | "Crie uma disciplina para começar." + ação | "Tempo não registrado" + retry | — | anel de tempo | — |
| Progresso | skeleton | "Estude para ver seu progresso." | estado neutro + retry | "Semana atual (parcial)" | gráfico + meta + streak | — |
| Ajustes | — | — | erro por campo inline | — | form salvo | toggle de notificação |

**Faixa de lembretes sem permissão (RN3.4):** faixa discreta no topo de "Hoje"
(neutra, hairline), ícone de sino outline + "Lembretes desligados. As tarefas
continuam aqui." + ação "Ativar". Não é modal; some ao conceder a permissão;
atrasadas continuam acima dela.

**Pomodoro ativo (RN3.5):** fora da tela `Estudar`, uma barra compacta persistente
no rodapé (lombada + "Foco · 24:10" + pausar/parar). Em background, a notificação
contínua do foreground service espelha o estado.

**Motion:** só para explicar estado (fade + 6 dp na entrada, tween de cor em
status, tween do número do timer); durações 120/180/240 ms, uma curva; proibido
loop/pulse/shimmer/bounce; respeita `MediaQuery.disableAnimations`.

## Acessibilidade (WCAG 2.2 AA, mobile)

- Alvos ≥48×48 dp com 8 dp de separação; ações destrutivas exigem confirmação.
- Contraste ≥4.5:1 texto / ≥3:1 componentes; foco visível (anel M3); fonte do
  sistema até 200% sem corte.
- `Semantics`/TalkBack: cada linha lê "Disciplina, tarefa, prazo, prioridade,
  status"; o anel do Pomodoro lê o tempo restante; ícones decorativos com
  `excludeSemantics`.
- Nunca só cor: atraso mostra selo textual "Atrasada" + ícone; status tem rótulo.
- Números tabulares e formato único; listas alinhadas.
- Erros e "meta batida" anunciados (`SemanticsService.announce`).

## Estratégia de erro

| Cenário | Comportamento |
|---|---|
| Sessão já ativa | `SESSION_ALREADY_ACTIVE`; UI mostra a barra da sessão ativa |
| Iniciar sem disciplina | `DISCIPLINE_REQUIRED` (ou "Sem disciplina" explícito) |
| Permissão de notificação negada | Sem agendamento + faixa in-app; `notifications_enabled = 0` |
| Exact alarm indisponível | Fallback inexato silencioso |
| Falha ao gravar estado do Pomodoro | Mantém estado em memória, retenta no próximo tick; log local |
| Banco corrompido/erro de migration | Tela de erro com instrução; nada de crash silencioso |
| Excluir disciplina com pendentes sem confirmação | `CONFIRMATION_REQUIRED` com contagem |

## Impacto em sistemas existentes

Projeto novo, sem sistemas legados; sem backend. Acoplamentos externos são apenas
APIs nativas do Android (notificações, alarmes, foreground service).

## Plano de rollback

- Código: reverter o commit problemático; migrations Drift são versionadas.
- Banco local: `schemaVersion` + migrations; em caso de migration destrutiva,
  documentar e oferecer recriar (dados são locais).
- Pomodoro: desligar foreground service e manter o timer em memória (perde
  persistência, mas não trava o app).
- Lembretes: desagendar tudo (`cancelAll`) e manter a lista como fonte da verdade.

## Dependências externas

- Flutter estável + Android SDK; emulador API 34.
- Pacotes: `drift`, `sqlite3_flutter_libs`, `flutter_riverpod`, `go_router`,
  `freezed_annotation`, `flutter_local_notifications`, `timezone`,
  `flutter_timezone`, `flutter_foreground_task`, `clock`, `uuid`, `intl`.
- Dev: `build_runner`, `drift_dev`, `freezed`, `mocktail`, `fake_async`,
  `integration_test`, `flutter_lints`.

## Plano de testes

| Nível | Escopo | Ferramenta |
|---|---|---|
| Unidade | ordering/atraso, janela de semana, streak, progresso da meta, máquina do Pomodoro, cálculo de gatilhos de lembrete | `flutter_test` + `clock`/`fake_async` |
| Integração de dados | CRUD e agregações dos repositórios | Drift `NativeDatabase.memory()` |
| Widget | lista ordenada + selo "Atrasada", form de disciplina, controles do Pomodoro, Progresso (com/sem meta), Ajustes | `flutter_test` + `ProviderScope` com DB in-memory e clock falso |
| Golden | "Hoje" (claro/escuro), detalhe de disciplina, Progresso (com/sem meta), Pomodoro (idle/foco/pausa) | `matchesGoldenFile`, fontes fixas |
| Integration (emulador) | permissão de notificação, exact→inexato, agendar/cancelar, reagendar em boot/fuso, foreground service sobrevive a background, E2E do fluxo principal | `integration_test` |

- **Relógio falso:** `withClock(Clock.fixed(...))` e `fake_async` para timers;
  fuso fixado em `America/Fortaleza` (via `tz` injetável).
- **Drift in-memory:** `AppDatabase(NativeDatabase.memory())`; cada teste isola o
  banco.
- **Notificação/alarme:** lógica coberta por unidade com um `NotificationService`
  falso; comportamento real coberto por `integration_test` em emulador (o host não
  tem o SO Android).
- **E2E do fluxo principal:** criar disciplina → criar tarefa → iniciar foco →
  concluir → minutos na disciplina/meta → concluir tarefa → estatística e streak.
- **Fixtures:** em `test/fixtures/`, nunca importadas pelo app.

## Métricas de sucesso

- `flutter analyze`, `flutter test` e `flutter test integration_test` verdes.
- Virada de semana/dia e streak determinísticos com relógio falso.
- Sessão de foco recuperada após kill com tempo correto (teste de recuperação).
- E2E do fluxo principal passa em emulador.
- Nenhum dado fixo de produção; seeder só em debug/`SEED=true`.
- Auditoria de acessibilidade do fluxo principal sem violação crítica.

## Riscos e trade-offs

- **Foreground service por OEM:** mitigado por persistência + recuperação; documentar.
- **Exact alarms:** fallback inexato + faixa in-app.
- **Domínio `freezed` + mappers:** mais código; ganho em teste/evolução.
- **`local_date` armazenado:** rápido para agregação, mas fica “preso” ao fuso do
  momento da escrita; aceitável no MVP (alvo Fortaleza).
- **Golden tests:** sensíveis a fonte; usar fontes empacotadas e poucas telas.
- **Sem deploy/telemetria:** portfólio local; sem métricas de uso remotas.

## Checklist de design

- [x] Opções relevantes consideradas (estado, dados, IDs, notificações, Pomodoro, domínio).
- [x] Trade-offs explícitos.
- [x] Fluxo de dados do input ao output.
- [x] Cenários de falha mapeados.
- [x] Modelo de dados com constraints (incl. "uma sessão ativa").
- [x] Casos de uso e repositórios definidos.
- [x] Lifecycle do Pomodoro e recuperação.
- [x] Agendamento/reagendamento de notificações.
- [x] Direção visual, tokens, estados e acessibilidade.
- [x] Plano de testes (unit/widget/golden/integration, fake clock, Drift in-memory, emulador).
- [x] Plano de rollback.
- [x] Tasks podem ser derivadas diretamente.
