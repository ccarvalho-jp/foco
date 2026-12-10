# Tasks — MVP Foco

Atualizado em: 2026-12-10
Status geral: `[x] M1 concluído em 2026-12-10 (T02–T06); gate verde. Próximo: M2.`

## Convenções

- Um commit por task (ou por diff coeso dentro da task); mensagem no imperativo:
  `feat(tasks): ...`, `test(streak): ...`, `chore(android): ...`.
- Nada de dado de teste fixo no código de produção; fixtures em `test/fixtures`,
  seeder em `lib/dev/seeder.dart` (debug/`SEED=true`).
- TDD quando viável: teste que falha → implementação → teste que passa.
- Gates rodam localmente antes de cada commit; CI repete no push.
- Task só fecha quando “Feito quando” e o gate passam.
- `[P]` indica que a task pode rodar em paralelo com as demais do mesmo lote.
- Tasks que exigem dispositivo estão marcadas **[emulador]** — não rodam no host.

## Fase 0 — Gate 1

### T00 — Especificação do MVP
**O quê:** Criar `.specs/project/{PROJECT,ROADMAP,STATE}.md` e `.specs/features/mvp/{spec,design,tasks}.md`.
**Onde:** `.specs/`
**Depende de:** nenhuma · **Paralela:** N
**Feito quando:**
- [x] RN3.1–RN3.9 cobertas com critérios de aceite testáveis.
- [x] Modelo de dados, casos de uso/repositórios, lifecycle do Pomodoro, agendamento/reagendamento, overdue/streak/semana, "Sem disciplina", offline-first, acessibilidade e plano de testes definidos.
- [x] Tasks atômicas com gates.
**Gate:** revisão do Maestro no Gate 1 — **aprovado em 2026-12-10**.
**Rastreia:** RN3.1–RN3.9, MVP, regras gerais.

### T01 — Bootstrap do repositório
**O quê:** `git init -b main`, README inicial, `.gitignore` Flutter, repo público e push.
**Onde:** raiz do projeto
**Depende de:** T00 (ou antes, para versionar a spec) · **Paralela:** N
**Feito quando:**
- [x] Repo `ccarvalho-jp/foco` público.
- [x] Commit bootstrap `c5dc05d`.
- [x] README com problema, stack e placeholders de execução.
**Gate:** `gh repo view ccarvalho-jp/foco` → encontrado; `git log --oneline` → bootstrap.
**Rastreia:** R13.

## Fase 1 — Fundação

### T02 — Scaffold Flutter Android-only + ferramentas
**O quê:** `flutter create` (Android-only), dependências base, `analysis_options.yaml` com lints estritos, estrutura `lib/{app,core,data,domain,features,dev}`, `app.dart`/`main.dart`, `flutter_lints`, CI inicial.
**Onde:** `pubspec.yaml`, `analysis_options.yaml`, `lib/`, `.github/workflows/ci.yml`, `android/`
**Depende de:** T01 · **Paralela:** N
**Feito quando:**
- [x] `flutter run` sobe a tela inicial no emulador (commit `2058cae`).
- [x] `flutter analyze` e `flutter test` (smoke) passam.
- [x] Lints estritos habilitados (`strict-casts`, `strict-inference`, `strict-raw-types`).
- [x] CI roda `flutter analyze` + `flutter test` (commit `2b4dd0e`).
**Gate:** `flutter analyze && flutter test` → exit 0; smoke no emulador. **OK (2026-12-10).**
**Rastreia:** R14, R17.

### T03 — Drift: banco, tabelas, converters e harness in-memory
**O quê:** `AppDatabase`, tabelas `disciplines`, `tasks`, `study_sessions`, `pomodoro_state`, `settings` (com `CHECK(id=1)` e `ON DELETE SET NULL`), converters de enums/DateTime, migrations `schemaVersion=1`, harness `NativeDatabase.memory()`.
**Onde:** `lib/data/db/`, `test/support/db.dart`
**Depende de:** T02 · **Paralela:** N
**Feito quando:**
- [x] `build_runner` gera o código; `AppDatabase` abre in-memory nos testes (commit `0274ca2`).
- [x] FKs `ON DELETE SET NULL` funcionam (excluir disciplina anula `tasks.discipline_id` e `study_sessions.discipline_id`).
- [x] Inserir uma segunda linha em `pomodoro_state` falha (`CHECK(id=1)`).
- [x] Teste de reabertura/migration básica passa (commit `6c553e0`).
**Gate:** `dart run build_runner build -d && flutter test test/data/db` → exit 0. **OK (6/6).**
**Rastreia:** R11, R14.

### T04 — Core de tempo: clock, fuso, semana e data local `[P]`
**O quê:** Providers de `Clock` e `Timezone`; `WeekWindow.of(now, tz)` (seg→dom) e `localDate` (`yyyy-MM-dd`), com testes de borda (virada de dia, mês, ano; DST se aplicável).
**Onde:** `lib/core/clock.dart`, `lib/core/time/`, `test/unit/time/`
**Depende de:** T02 · **Paralela:** S (paralelo com T03/T05)
**Feito quando:**
- [x] Janela de semana correta para um conjunto de datas fixas em `America/Fortaleza`.
- [x] `localDate` correto perto da meia-noite (23:59 e 00:01).
- [x] Nenhum `DateTime.now()` fora do provider de clock (grep: só o próprio `clock.dart`).
**Gate:** `flutter test test/unit/time` → exit 0. **OK (17/17; commit `8daae97`).**
**Rastreia:** R10, R14.

### T05 — Identidade visual e componentes base
**O quê:** Tema M3 claro/escuro com tokens (cores, tipografia com `tabular figures`, grid 4 dp, raios), componentes base (linha de lista com lombada, selo de status), fontes empacotadas. No M1 usa a fonte do sistema; IBM Plex empacotada fica para o refinamento (M6). Botão/campo usam primitivos M3 até os formulários (T07/T08).
**Onde:** `lib/app/theme/`, `lib/features/common/widgets/`
**Depende de:** T02 · **Paralela:** S (paralelo com T03/T04)
**Feito quando:**
- [x] Tema claro/escuro aplicado; contraste AA nos tokens principais.
- [x] Componente de linha de lista renderiza lombada de cor + título + meta (golden).
- [x] Golden base de uma linha em claro/escuro passa (commit `b08d569`).
**Gate:** `flutter test test/widget test/golden` → exit 0. **OK (6/6).**
**Rastreia:** R15, R16.

### T06 — Navegação e shell de abas
**O quê:** `GoRouter` com `StatefulShellRoute` e as abas Hoje, Disciplinas, Estudar, Progresso + Ajustes no AppBar; telas placeholder com estados vazios reais.
**Onde:** `lib/app/router.dart`, `lib/features/*/…`
**Depende de:** T05 · **Paralela:** N
**Feito quando:**
- [x] Navegação entre as 4 abas preserva estado e scroll (`StatefulShellRoute.indexedStack`).
- [x] Ajustes acessível pelo AppBar.
- [x] Widget test de boot/navegação básica passa (`test/widget_test.dart`).
**Gate:** `flutter test test/widget_test.dart` → exit 0; smoke no emulador. **OK (commit `b4d6edd`).**
**Rastreia:** R16.

## Fase 2 — Disciplinas e tarefas

### T07 — CRUD de disciplinas (RN3.1)
**O quê:** Repositório/casos de uso e telas de listar/criar/editar disciplina (nome, cor da paleta, professor opcional); ordenação por nome sem acento.
**Onde:** `lib/domain/…`, `lib/data/repositories/discipline_repository.dart`, `lib/features/disciplines/`
**Depende de:** T03, T06 · **Paralela:** N
**Feito quando:**
- [ ] Criar/editar persiste; nome vazio é rejeitado; professor opcional.
- [ ] Cor escolhida na paleta fixa; reflete na linha de lista.
- [ ] Lista ordenada corretamente (com/sem acento).
**Gate:** `flutter test test/{unit,widget}/disciplines` → exit 0.
**Rastreia:** R01, R11.

### T08 — CRUD de tarefas (RN3.2)
**O quê:** Repositório/casos de uso e telas de criar/editar/excluir tarefa (título, disciplina, **prazo opcional** via date+time picker, prioridade, status); concluir/reabrir gerencia `completedAt`.
**Onde:** `lib/data/repositories/task_repository.dart`, `lib/features/tasks/`
**Depende de:** T07 · **Paralela:** N
**Feito quando:**
- [ ] Criar exige título; **prazo é opcional**; defaults média/pendente.
- [ ] `disciplineId` pode ser nulo ("Sem disciplina").
- [ ] Concluir grava `completedAt`; reabrir limpa.
**Gate:** `flutter test test/{unit,widget}/tasks` → exit 0.
**Rastreia:** R02.

### T09 — Ordenação e atraso automático (RN3.3) `[P]`
**O quê:** Serviço `ordering` (atrasadas → pendentes **com prazo** por `dueAt` → pendentes **sem prazo** → concluídas) e derivação `isOverdue` (`dueAt != null && dueAt < now && status != DONE`) com relógio; selo textual "Atrasada" + ícone na linha.
**Onde:** `lib/domain/services/ordering.dart`, `lib/features/tasks/widgets/`
**Depende de:** T08, T04 · **Paralela:** S (paralelo com T10)
**Feito quando:**
- [ ] Ordenação determinística conforme a spec, com casos de empate.
- [ ] Tarefa **sem prazo** nunca atrasa e fica **depois** das com prazo.
- [ ] Avançar o relógio falso além do `dueAt` move a tarefa ao topo sem reabrir.
- [ ] Atraso nunca depende só de cor.
**Gate:** `flutter test test/unit/ordering test/widget/tasks_overdue` → exit 0.
**Rastreia:** R03, R15.

### T10 — "Sem disciplina" + exclusão de disciplina (RN3.8) `[P]`
**O quê:** Bucket "Sem disciplina" na lista e nas estatísticas; `DeleteDiscipline` com gate de confirmação quando há tarefas pendentes (contagem no diálogo); `ON DELETE SET NULL` cobre tarefas e sessões; mover tarefas ao excluir.
**Onde:** `lib/domain/usecases/delete_discipline.dart`, `lib/features/disciplines/`
**Depende de:** T07, T08 · **Paralela:** S (paralelo com T09)
**Feito quando:**
- [ ] Sem pendentes: exclui com confirmação simples.
- [ ] Com pendentes: exige confirmação, mostra a contagem e move para "Sem disciplina".
- [ ] Sessões antigas continuam somando no bucket; nada é apagado em cascata.
**Gate:** `flutter test test/{unit,widget}/discipline-delete` → exit 0.
**Rastreia:** R08, R11.

## Fase 3 — Lembretes

### T11 — NotificationService, permissão e manifest
**O quê:** Envoltório de `flutter_local_notifications`: canais, `zonedSchedule`, `AndroidScheduleMode.exactAllowWhileIdle` com detecção de `canScheduleExactAlarms` e fallback inexato; pedido de `POST_NOTIFICATIONS`; manifest com permissões e receivers.
**Onde:** `lib/data/notifications/`, `android/app/src/main/AndroidManifest.xml`
**Depende de:** T02 · **Paralela:** S (pode começar com T09/T10)
**Feito quando:**
- [ ] Serviço inicializa e cria canal; IDs determinísticos por `(taskId, kind)`.
- [ ] Fallback inexato ativado quando exact não é permitido.
- [ ] Manifest declara `POST_NOTIFICATIONS`, `SCHEDULE_EXACT_ALARM`/`USE_EXACT_ALARM`, `RECEIVE_BOOT_COMPLETED`, `FOREGROUND_SERVICE*` e receivers.
**Gate:** `flutter analyze && flutter test test/unit/notifications` → exit 0; smoke [emulador].
**Rastreia:** R04.

### T12 — ReminderScheduler: agendar/cancelar/reagendar (RN3.4)
**O quê:** Cálculo dos gatilhos 1 dia/1 h (offsets configuráveis, só futuros) para tarefas **com prazo**, agendar/cancelar por tarefa, `rescheduleAll`, guardando `notifications_enabled`.
**Onde:** `lib/data/notifications/reminder_scheduler.dart`
**Depende de:** T11, T08, T04 · **Paralela:** N
**Feito quando:**
- [ ] Prazo >24 h → 2 gatilhos; <24 h → 1 gatilho; concluída/passada/**sem prazo** → 0.
- [ ] Concluir/excluir cancela; reabrir reagenda (com serviço falso, relógio falso).
- [ ] Toggles/offsets de Ajustes alteram o agendamento.
**Gate:** `flutter test test/unit/reminder_scheduler` → exit 0.
**Rastreia:** R04.

### T13 — Faixa in-app sem permissão + ciclo de permissão `[P]`
**O quê:** Faixa em "Hoje" quando `notifications_enabled = 0` ("Lembretes desligados. As tarefas continuam aqui." + "Ativar"); conceder permissão dispara `rescheduleAll`.
**Onde:** `lib/features/tasks/widgets/reminders_banner.dart`
**Depende de:** T12, T09 · **Paralela:** S (paralelo com T14)
**Feito quando:**
- [ ] Faixa aparece/desaparece conforme a permissão; atrasadas ficam acima dela.
- [ ] Conceder permissão reagenda tudo e some a faixa.
- [ ] Widget test cobre os dois estados.
**Gate:** `flutter test test/widget/reminders_banner` → exit 0.
**Rastreia:** R04, R15.

### T14 — Integração Android: exact/inexato, BOOT_COMPLETED e fuso **[emulador]**
**O quê:** `TimezoneChangedReceiver` próprio (chama `rescheduleAll`) e verificação do boot receiver do plugin; teste de integração que agenda, encerra e reabre e confirma reconstrução; cenário de exact negado → inexato.
**Onde:** `android/app/src/main/`, `integration_test/notifications_test.dart`
**Depende de:** T12, T13 · **Paralela:** N
**Feito quando:**
- [ ] Após `BOOT_COMPLETED` (simulado) os agendamentos são reconstruídos.
- [ ] Mudança de fuso dispara reagendamento (sem duplicar notificações).
- [ ] Sem exact alarm, o gatilho continua agendado (inexato).
**Gate:** `flutter test integration_test/notifications_test.dart` em emulador → exit 0.
**Rastreia:** R04, R14.

## Fase 4 — Pomodoro

### T15 — Máquina de estados e persistência (RN3.5) `[P]`
**O quê:** `pomodoro_machine` (transições start/pause/resume/complete/skip/cancel), persistência em `pomodoro_state`, gravação de `StudySession` no foco concluído, invariante "uma sessão ativa".
**Onde:** `lib/domain/services/pomodoro_machine.dart`, `lib/data/repositories/pomodoro_repository.dart`
**Depende de:** T03, T07, T04 · **Paralela:** S (paralelo com T11)
**Feito quando:**
- [ ] Transições e efeitos conforme a tabela do design (fake clock).
- [ ] Segunda sessão ativa → `SESSION_ALREADY_ACTIVE` (domínio e banco).
- [ ] Foco concluído cria `StudySession` com `focusMinutes`; pausa não cria; cancelar não cria.
**Gate:** `flutter test test/unit/pomodoro_machine` → exit 0.
**Rastreia:** R05.

### T16 — Recuperação de sessão após kill `[P]`
**O quê:** `RecoverActive` recalcula o restante pelo relógio de parede; se `remaining ≤ 0`, conclui a fase e aplica a transição (registra foco/pausa).
**Onde:** `lib/domain/usecases/recover_active_session.dart`
**Depende de:** T15 · **Paralela:** S (paralelo com T11)
**Feito quando:**
- [ ] Simular kill no meio do foco e reabrir recupera tempo correto.
- [ ] Foco cujo tempo já passou conclui e grava a sessão na recuperação.
- [ ] Pausado recupera sem consumir tempo.
**Gate:** `flutter test test/unit/pomodoro_recovery` → exit 0.
**Rastreia:** R05.

### T17 — UI do Pomodoro + barra persistente
**O quê:** Tela `Estudar` (seleção de disciplina, anel de tempo, iniciar/pausar/parar, foco/pausa) e barra compacta persistente nas outras abas.
**Onde:** `lib/features/pomodoro/`
**Depende de:** T15, T06 · **Paralela:** N
**Feito quando:**
- [ ] Iniciar/pausar/retomar/parar funcionam com estado refletido na barra.
- [ ] Tempo em `tabular-nums`; anel lê o restante para TalkBack.
- [ ] Golden de idle/foco/pausa passa.
**Gate:** `flutter test test/{widget,golden}/pomodoro` → exit 0.
**Rastreia:** R05, R15, R16.

### T18 — Foreground service + notificação contínua **[emulador]**
**O quê:** `flutter_foreground_task` com notificação contínua (tempo, disciplina, ações iniciar/pausar/parar); sobrevive a background/kill; remove ao concluir.
**Onde:** `lib/data/pomodoro/foreground_service.dart`, `android/`
**Depende de:** T17 · **Paralela:** N
**Feito quando:**
- [ ] Mandar o app para background mantém o timer vivo e a notificação visível.
- [ ] Ações da notificação controlam a sessão.
- [ ] Ao concluir/cancelar, a notificação some.
**Gate:** `flutter test integration_test/pomodoro_service_test.dart` em emulador → exit 0.
**Rastreia:** R05, R14.

## Fase 5 — Meta e estatísticas

### T19 — Ajustes + meta semanal (RN3.6) `[P]`
**O quê:** `SettingsRepository` + tela de Ajustes (meta em horas com passo 0,5 → minutos, tempos do Pomodoro, toggles/offsets de lembrete) e barra de progresso + comemoração por semana.
**Onde:** `lib/features/settings/`, `lib/features/progress/`
**Depende de:** T03, T15 · **Paralela:** S (paralelo com T20)
**Feito quando:**
- [ ] Definir/limpar meta reflete em minutos e na barra (`X h de Y h`).
- [ ] Sem meta → CTA "Definir meta".
- [ ] Cruzar 100% comemora uma vez por semana (`last_celebrated_week_start`).
**Gate:** `flutter test test/{unit,widget}/weekly_goal` → exit 0.
**Rastreia:** R06.

### T20 — Estatísticas e streak (RN3.9) `[P]`
**O quê:** `stats` service (minutos por disciplina na janela, tarefas concluídas) e `streak` service (dias consecutivos, âncora hoje/ontem); agregações em SQL.
**Onde:** `lib/domain/services/{stats,streak}.dart`, DAOs
**Depende de:** T03, T04, T08 · **Paralela:** S (paralelo com T19)
**Feito quando:**
- [ ] Minutos por disciplina conferem com as sessões da janela; nulo → "Sem disciplina".
- [ ] Tarefas concluídas contam só na janela.
- [ ] Streak cobre: hoje sem sessão, buraco de um dia, virada de mês/ano.
**Gate:** `flutter test test/unit/stats test/unit/streak` → exit 0.
**Rastreia:** R09.

### T21 — Tela Progresso
**O quê:** Tela com meta, minutos por disciplina, tarefas concluídas e streak; estados (empty/partial "semana atual"/success/error); golden.
**Onde:** `lib/features/progress/`
**Depende de:** T19, T20, T06 · **Paralela:** N
**Feito quando:**
- [ ] Números batem com as agregações; semana parcial rotulada.
- [ ] Empty e sem-meta claros; nada inventado.
- [ ] Golden com/sem meta passa.
**Gate:** `flutter test test/{widget,golden}/progress` → exit 0.
**Rastreia:** R09, R06, R15.

### T22 — Virada de semana e fuso (R10)
**O quê:** Testes de integração de widget com relógio falso: domingo 23:59 → segunda 00:00 zera a janela/progresso; mudança de data local não corrompe streak.
**Onde:** `test/widget/week_rollover_test.dart`
**Depende de:** T19, T20, T21 · **Paralela:** N
**Feito quando:**
- [ ] Progresso da semana anterior não vaza para a nova.
- [ ] Rótulo "Semana de X–Y" e streak corretos na virada.
**Gate:** `flutter test test/widget/week_rollover_test.dart` → exit 0.
**Rastreia:** R10.

## Fase 6 — Hardening e entrega

### T23 — Seeder de debug + fixtures `[P]`
**O quê:** `DevSeeder` idempotente (disciplinas/tarefas/sessões de exemplo) atrás de `kDebugMode`/`--dart-define=SEED=true`; fixtures de teste separadas.
**Onde:** `lib/dev/seeder.dart`, `test/fixtures/`
**Depende de:** T20 · **Paralela:** S (paralelo com T24)
**Feito quando:**
- [ ] Em release, nenhum dado é inserido (teste verifica o guard).
- [ ] Em debug/`SEED=true`, o seeder popula dados coerentes.
- [ ] Fixtures não são importadas por `lib/`.
**Gate:** `flutter test test/unit/seeder_guard` → exit 0.
**Rastreia:** R12.

### T24 — Acessibilidade, estados e movimento `[P]`
**O quê:** Semântica TalkBack nas linhas/anéis, alvos ≥48 dp, contraste AA, temas claro/escuro, redução de movimento, anúncio de "meta batida" e erros.
**Onde:** componentes e telas
**Depende de:** T17, T21 · **Paralela:** S (paralelo com T23)
**Feito quando:**
- [ ] TalkBack lê disciplina/tarefa/prazo/prioridade/status e o tempo do Pomodoro.
- [ ] Sem violação crítica nos fluxos principais; fonte 200% sem corte.
- [ ] `disableAnimations` desliga transições decorativas.
**Gate:** checklist de a11y + `flutter test test/widget/a11y` → exit 0.
**Rastreia:** R15, R16.

### T25 — E2E do fluxo principal **[emulador]**
**O quê:** `integration_test` do fluxo: criar disciplina → criar tarefa → iniciar foco → concluir → minutos na disciplina e na meta → concluir tarefa → estatística e streak.
**Onde:** `integration_test/main_flow_test.dart`
**Depende de:** T21, T24 · **Paralela:** N
**Feito quando:**
- [ ] E2E passa em run limpo em emulador; dados isolados por execução.
- [ ] Nenhum dado fixo; sem rede.
**Gate:** `flutter test integration_test/main_flow_test.dart` em emulador → exit 0.
**Rastreia:** R14, todos os fluxos.

### T26 — README completo + CI + tag
**O quê:** README final (problema, stack, como rodar, seeders, limitações) e CI (analyze, test, build do APK de debug); tag `v0.1.0`.
**Onde:** `README.md`, `.github/workflows/ci.yml`
**Depende de:** T25 · **Paralela:** N
**Feito quando:**
- [ ] Execução do zero documentada e reproduzível.
- [ ] CI verde; limitações do MVP (OEM/foreground service, fuso, sem deploy) documentadas.
- [ ] Tag `v0.1.0` criada e push.
**Gate:** CI verde + checklist de release.
**Rastreia:** R13, R17.

### T27 — Gate final
**O quê:** Regressão completa, revisão de README e ausência de segredos/dados fixos.
**Onde:** repositório
**Depende de:** T26 · **Paralela:** N
**Feito quando:**
- [ ] `flutter analyze && flutter test && flutter test integration_test` passam.
- [ ] Nenhum segredo/dado fixo; seeder só em debug.
- [ ] README reproduz o fluxo e tem print/GIF.
**Gate:** suíte completa + checklist de release revisado pelo Maestro.
**Rastreia:** R12, R13, R14, R15, R16, R17.

## Lotes de paralelismo sugeridos

| Lote | Tasks | Observação |
|---|---|---|
| A | T03 + T04[P] + T05[P] | Dados, tempo e tema não compartilham arquivos |
| B | T09[P] + T10[P] | Ordenação/atraso e exclusão/"Sem disciplina" são independentes após T08 |
| C | T11 → T12 + T13[P] | Notificação base antes do scheduler; faixa in-app em paralelo ao T14 |
| D | T15[P] + T16[P] | Máquina de estados e recuperação avançam juntas com contrato combinado |
| E | T19[P] + T20[P] | Meta e estatísticas dependem só de dados/sessões |
| F | T23[P] + T24[P] | Seeder e acessibilidade em paralelo antes do E2E |

## Riscos de execução

- **T03:** validar cedo o `CHECK(id=1)` e o `ON DELETE SET NULL` no SQLite
  in-memory; Drift exige config de FKs por conexão.
- **T11/T14:** manifest e receivers dependem de builds Android; testar em emulador
  API 34 e conferir exact/inexato.
- **T15/T16:** o helper de tempo precisa ser único (UI, recuperação e service) para
  não divergir; testar com `fake_async`.
- **T18:** OEM pode matar o service; documentar e testar retomada por persistência.
- **T24:** TalkBack e contraste exigem inspeção manual além do teste.
- **T25:** E2E no emulador pode ser flaky por tempo; usar `pumpAndSettle` com
  relógio controlado e sem esperas reais longas.

## Definição de pronto (por task)

- Critérios “Feito quando” atendidos.
- Gate executado com sucesso (no host ou emulador, conforme marcado).
- Testes novos/ajustados.
- `flutter analyze` e `flutter test` verdes (quando aplicável).
- Sem dado de teste fixo no código de produção.
- Documentação/spec atualizadas quando o contrato mudar.
- Commit coeso com mensagem clara.
