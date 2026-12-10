# MVP — Spec (Foco)

Atualizado em: 2026-12-10
Feature: `mvp`
Fonte de verdade: `/home/pablojonh/Projetos/Teste-Pessoal/docs/regras-de-negocio.md` (seção 3, RN3.1–RN3.9) + decisões do Maestro.

## Contexto

O Foco é o terceiro projeto do portfólio e o único mobile. O MVP precisa provar um
fluxo completo de estudo offline: cadastrar disciplinas e tarefas, receber
lembretes, estudar com o Pomodoro, bater uma meta semanal e ver estatísticas
reais. Não há backend, conta nem nuvem: tudo vive no aparelho (RN3.7).

## Problema real

O estudante perde prazos por não ter um lugar único para eles e não sabe quanto
tempo estudou por disciplina porque planner e Pomodoro vivem separados. O MVP
resolve as duas coisas juntas, sem depender de internet.

## Atores

- **Estudante (único ator):** cadastra disciplinas e tarefas, estuda com o
  Pomodoro, acompanha meta e estatísticas. Sem login, sem papéis.

## Requisitos

| ID | Requisito | Prioridade | Rastreia |
|---|---|---|---|
| R01 | CRUD de disciplinas: nome (obrigatório, único na prática da lista), cor e professor (opcional); a cor identifica a disciplina em toda a UI | Must | RN3.1 |
| R02 | CRUD de tarefas: título, disciplina (ou "Sem disciplina"), prazo (opcional), prioridade (baixa/média/alta) e status (pendente/em andamento/concluída) | Must | RN3.2 |
| R03 | Atraso automático: tarefa vencida e não concluída é tratada como atrasada e aparece no topo da lista | Must | RN3.3 |
| R04 | Lembretes locais 1 dia e 1 hora antes da entrega, configuráveis; sem permissão de notificação, o aviso aparece na lista de tarefas | Must | RN3.4 |
| R05 | Pomodoro 25/5 configurável, uma sessão ativa por vez, estado persistido (sobrevive a background/kill); ao concluir, os minutos são registrados na disciplina | Must | RN3.5 |
| R06 | Meta semanal única (horas/semana), progresso em barra e comemoração ao bater | Must | RN3.6 |
| R07 | Offline-first: nenhuma feature depende de rede; dados no aparelho | Must | RN3.7 |
| R08 | Exclusão de disciplina com tarefas pendentes exige confirmação; as tarefas vão para "Sem disciplina" | Must | RN3.8 |
| R09 | Estatísticas da semana: minutos por disciplina, tarefas concluídas e streak de dias seguidos | Must | RN3.9 |
| R10 | Semana segunda→domingo no fuso local (`America/Fortaleza`); meta zera segunda 00:00 | Must | Decisão |
| R11 | Bucket "Sem disciplina" para tarefas e sessões com `disciplineId` nulo; aparece na UI e nas estatísticas | Must | RN3.8/Decisão |
| R12 | Seeders só em debug ou `--dart-define=SEED=true`; fixtures de teste separadas; nenhum dado fixo em produção | Must | Regras gerais |
| R13 | README com problema, stack, como rodar e print/GIF; execução local documentada | Should | Regras gerais |
| R14 | Testes unit/widget/golden/integration com relógio falso e Drift in-memory; emulador Android para notificações/alarmes | Must | Gate 1 |
| R15 | Acessibilidade WCAG 2.2 AA e estados loading/empty/error/partial/success/permission por tela | Should | Qualidade |
| R16 | UI Material 3 com identidade própria, sem AI-slop (ver design) | Should | Qualidade |
| R17 | CI com analyze, testes e build | Should | Qualidade |

## Regras detalhadas

### 1. Disciplina (RN3.1)

- Campos: `name` (obrigatório, 1–60 chars após `trim`), `color` (obrigatório,
  escolhido de uma paleta fixa acessível), `teacher` (opcional, 0–80 chars).
- A cor é o identificador visual da disciplina em: linha de tarefa (lombada),
  anel do Pomodoro, gráfico de estatísticas e detalhe da disciplina.
- Nome duplicado: permitido no banco, mas a UI avisa e pede confirmação
  (defensivo). A ordenação padrão é por nome, sem acento, case-insensitive.
- Não há exclusão lógica: excluir remove a disciplina (ver §7).

### 2. Tarefa e ordenação (RN3.2, RN3.3)

- Campos: `title` (1–120 chars), `disciplineId` (nulo = "Sem disciplina"),
  `dueAt` (**opcional** — data/hora de entrega; ausente = "sem prazo"),
  `priority` (`LOW`/`MEDIUM`/`HIGH`, default `MEDIUM`), `status`
  (`PENDING`/`IN_PROGRESS`/`DONE`, default `PENDING`), `completedAt` (preenchido
  quando `DONE`; limpo ao reabrir).
- **Atraso é derivado, nunca armazenado:** `isOverdue = dueAt != null &&
  dueAt < now() && status != DONE`. Tarefa **sem prazo nunca é atrasada**.
  Calculado na leitura com o relógio atual, para que a virada do tempo não deixe
  estado velho.
- **Ordenação da lista de tarefas** (determinística):
  1. Atrasadas (`isOverdue`) por `dueAt` crescente (mais vencida primeiro).
  2. Pendentes/em andamento **com prazo** (não atrasadas) por `dueAt` crescente.
  3. Pendentes/em andamento **sem prazo** (depois das com prazo), por prioridade
     (alta→baixa) e depois `title`.
  4. Concluídas por `completedAt` decrescente.
  5. Empate dentro de cada grupo: prioridade (alta→baixa) e depois `title`
     (collation base, sem acento).
- Marcar como `DONE` grava `completedAt = now()` e cancela lembretes pendentes;
  reabrir (`PENDING`/`IN_PROGRESS`) limpa `completedAt` e reagenda lembretes.
- Tarefa sem prazo não gera lembrete nem entra em "atrasadas"; continua na lista,
  no grupo "sem prazo".

### 3. Lembretes (RN3.4)

- Para cada tarefa **não concluída** e **com prazo** (`dueAt` definido) no futuro e
  lembretes ligados, agendar até dois gatilhos:
  - **1 dia antes:** `dueAt − dayBeforeOffset` (default 24 h).
  - **1 hora antes:** `dueAt − hourBeforeOffset` (default 1 h).
- Tarefa **sem prazo** não gera nenhum gatilho.
- Só agenda gatilho cujo instante ainda está no futuro no momento do agendamento;
  se `dueAt` estiver a menos de 24 h, o gatilho de 1 dia é omitido.
- `dayBeforeOffset`, `hourBeforeOffset` e os dois liga/desliga são configuráveis
  em Ajustes (default 1440/60 min, ambos ligados).
- **Permissão (Android 13+):** pedir `POST_NOTIFICATIONS` no primeiro uso de
  lembretes. Sem permissão: **não** agenda e mostra faixa in-app na lista de
  tarefas ("Lembretes desligados. As tarefas continuam aqui.") com ação
  "Ativar". A lista continua mostrando prazos e atrasos normalmente.
- **Alarme (Android 12+):** tentar alarme exato
  (`SCHEDULE_EXACT_ALARM`/`USE_EXACT_ALARM`); se não concedido, cair para alarme
  inexato (janela aproximada) sem quebrar o fluxo.
- **Reagendamento** (obrigatório): no start do app, ao criar/editar/concluir/
  excluir tarefa, após conceder permissão, no `BOOT_COMPLETED` e em mudança de
  fuso (`ACTION_TIMEZONE_CHANGED`). Reagendar = cancelar todos os IDs da app e
  reconstruir a partir das tarefas atuais.
- ID de notificação determinístico por `(taskId, kind)` para cancelar/substituir
  sem duplicar.
- Notificação é **reforço**: nunca é a fonte da verdade do prazo.

### 4. Pomodoro (RN3.5)

- Tempos configuráveis: `focusMinutes` (default 25) e `breakMinutes` (default 5).
- **Uma sessão ativa por vez**, imposta também no banco (índice único parcial
  sobre as linhas ativas). Tentar iniciar outra retorna erro de domínio
  `SESSION_ALREADY_ACTIVE`; a UI mostra a barra da sessão ativa em vez do botão.
- Máquina de estados:

```
IDLE ──start──▶ FOCUS_RUNNING ⇄ FOCUS_PAUSED
                     │ complete
                     ▼
                 BREAK_RUNNING ⇄ BREAK_PAUSED
                     │ complete
                     ▼
                  COMPLETED
   (qualquer fase) ──cancel──▶ CANCELLED
```

- Transições:
  - `start`: exige disciplina escolhida (ou "Sem disciplina" explícito).
  - `pause`/`resume`: pausa acumula o tempo decorrido em `accumulated`.
  - conclusão de **foco**: cria uma `StudySession` (minutos = `focusMinutes`) na
    disciplina escolhida e vai para pausa.
  - pular pausa (`skipBreak`): vai para `IDLE` sem registrar nada (pausa não é
    sessão).
  - `cancel`: encerra sem registrar minutos.
- **Persistência e recuperação:** o estado (fase, status, `plannedMinutes`,
  `phaseStartedAt`, `lastResumedAt`, `accumulated`) é gravado a cada transição e
  com heartbeat. Ao abrir o app / criar o provider, o estado ativo é recarregado e
  o restante recalculado pelo relógio de parede:
  - `running`: `remaining = planned − accumulated − (now − lastResumedAt)`.
  - `paused`: `remaining = planned − accumulated`.
  - Se `remaining ≤ 0`: a fase é considerada concluída e as transições
    (registrar foco, ir para pausa) rodam na recuperação.
- **Foreground service (Android):** enquanto houver sessão ativa, uma notificação
  contínua mostra tempo restante, disciplina e ações iniciar/pausar/parar,
  mantendo o processo vivo mesmo com o app em background. Ao concluir, a
  notificação é removida.
- **Só foco concluído conta** (RN3.5): fase de foco cancelada/interrompida não
  gera estatística. (Decisão a validar com o Maestro — ver Suposições.)

### 5. Meta semanal (RN3.6, R10)

- **Meta única** recorrente: `weeklyGoalMinutes` (nulo = sem meta → CTA "Definir
  meta"). UI aceita horas com passo de 0,5 h.
- **Janela da semana:** `[segunda 00:00:00, próxima segunda 00:00:00)` no fuso
  local (alvo `America/Fortaleza`). O "reset" segunda 00:00 é apenas o início de
  uma nova janela — nenhum job de limpeza é necessário.
- **Progresso** = Σ minutos de `StudySession` cujo `focusEndedAt` cai na janela,
  dividido pela meta. Barra com valor e rótulo textual (`X h de Y h`).
- **Comemoração:** quando o progresso cruza ≥100% na semana, exibir estado de
  sucesso uma vez por semana (guardado por `lastCelebratedWeekStart`); reabrir o
  app não repete a comemoração.
- Semana em andamento é rotulada como parcial ("Semana atual").

### 6. Offline-first (RN3.7)

- Nenhuma feature faz requisição de rede. Dependências de rede são proibidas no
  MVP (nenhum cliente HTTP de domínio).
- Abertura do app não bloqueia em carregamento remoto: os dados vêm do SQLite
  local.
- Permissões usadas: notificações, alarmes e foreground service — nada de
  internet obrigatória.

### 7. Exclusão de disciplina e "Sem disciplina" (RN3.8, R11)

- **"Sem disciplina"** é um bucket (`disciplineId = NULL`), não uma entidade.
  Exibido com a mesma lombada cinza e rótulo "Sem disciplina" na lista e nas
  estatísticas.
- **Exclusão de disciplina:**
  - Sem tarefas pendentes (nenhuma tarefa com `status != DONE` vinculada):
    exclui direto (confirmação simples).
  - Com tarefas pendentes: exige confirmação explícita informando quantas
    tarefas irão para "Sem disciplina".
  - Efeito: `Task.disciplineId` e `StudySession.disciplineId` da disciplina
    passam a `NULL` (via `ON DELETE SET NULL`); as tarefas **não** são excluídas.
  - Sessões antigas permanecem contabilizadas no bucket "Sem disciplina".
- Nenhuma exclusão remove histórico de estudo.

### 8. Estatísticas e streak (RN3.9, R10)

Na janela da semana corrente, a tela Progresso mostra:

1. **Minutos por disciplina:** soma de `StudySession.minutes` agrupada por
   `disciplineId` (nulo → "Sem disciplina"). Ordenado desc.
2. **Tarefas concluídas:** contagem de tarefas com `status = DONE` e
   `completedAt` na janela.
3. **Streak (dias seguidos estudando):** número de dias locais consecutivos com
   ≥1 `StudySession`, terminando em hoje (se hoje tem sessão) ou ontem (se hoje
   ainda não tem). Algoritmo:
   - `days` = conjunto de datas locais com ≥1 sessão.
   - `anchor` = hoje se `hoje ∈ days`, senão ontem.
   - se `anchor ∉ days` → streak = 0; senão conta para trás dia a dia enquanto a
     data ∈ `days`.
- Estatística nunca é persistida como número fixo: é sempre recalculada da
  fonte (sessões/tarefas) para a janela atual.

### 9. Semana, fuso e relógio (R10)

- Semana segunda→domingo; dia e semana calculados no **fuso local do aparelho**
  (alvo `America/Fortaleza`), com a biblioteca `timezone` e um relógio injetável
  (`clock`).
- Nenhum componente usa `DateTime.now()` direto: tudo passa pelo `Clock`
  injetado, para permitir testes determinísticos de virada de dia/semana.
- Horários são armazenados como instantes UTC (epoch) e renderizados no fuso
  local.

### 10. Dados de demonstração e testes (R12, R14)

- Seeder de demonstração roda **só** em `kDebugMode` ou com
  `--dart-define=SEED=true`; cria disciplinas/tarefas/sessões de exemplo de forma
  idempotente.
- Nenhum dado de exemplo é embutido em código de produção.
- Fixtures de teste ficam em `test/` (por exemplo `test/fixtures/`) e não são
  importadas pelo app.
- Banco de teste: Drift com SQLite **in-memory**; relógio falso (`clock` +
  `fake_async`); tempo/fuso fixados em `America/Fortaleza`.
- Integração de notificações/alarmes e E2E do fluxo principal exigem **emulador
  Android** (não roda no host).

## Fora do escopo

- iOS, Web, Desktop.
- Backend, login, sincronização, backup.
- Repetição/subtarefas/anexos; notas ricas.
- Metas múltiplas/por disciplina e histórico de metas.
- Estatísticas mensais/anuais e exportação.
- Widgets de home screen, Wear OS, compartilhamento.
- Qualquer telemetria/analytics.

## Critérios de aceite

### R01 — Disciplinas

- [ ] Criar disciplina exige nome não vazio; cor é escolhida de paleta fixa.
- [ ] Editar altera nome/cor/professor; a cor muda em todas as telas.
- [ ] Lista ordenada por nome (sem acento, case-insensitive).
- [ ] Professor vazio é aceito (opcional).

### R02 — Tarefas

- [ ] Criar tarefa exige título; prazo é **opcional**; prioridade default média; status default pendente.
- [ ] Tarefa pode ficar sem disciplina (`disciplineId = NULL` → "Sem disciplina").
- [ ] Editar título/prazo/prioridade/disciplina/status persiste e reordena.
- [ ] Marcar como concluída grava `completedAt`; reabrir limpa `completedAt`.

### R03 — Atraso automático

- [ ] Tarefa com `dueAt` no passado e status ≠ concluída aparece no topo, com selo textual "Atrasada".
- [ ] **Tarefa sem prazo nunca é atrasada** e fica depois das tarefas com prazo.
- [ ] Concluir uma tarefa atrasada a remove do topo.
- [ ] A virada do tempo (relógio falso avançando além do `dueAt`) torna a tarefa atrasada sem reabrir o app.
- [ ] Tarefa concluída nunca é atrasada.

### R04 — Lembretes

- [ ] Tarefa com prazo >24 h gera dois gatilhos; prazo <24 h gera só o de 1 h.
- [ ] **Tarefa sem prazo não gera nenhum gatilho.**
- [ ] Concluir/excluir tarefa cancela os gatilhos; reabrir reagenda.
- [ ] Sem permissão: nada é agendado e a faixa in-app aparece na lista; conceder permissão reagenda tudo.
- [ ] Exact alarm indisponível cai para inexato sem erro visível.
- [ ] `BOOT_COMPLETED` e mudança de fuso reconstroem os agendamentos.
- [ ] Testes de agendamento usam relógio falso; integração real roda em emulador.

### R05 — Pomodoro

- [ ] Iniciar sessão com uma já ativa retorna `SESSION_ALREADY_ACTIVE`.
- [ ] Pausar/retomar preserva o tempo restante.
- [ ] Concluir a fase de foco cria uma `StudySession` na disciplina com `focusMinutes`.
- [ ] Cancelar a fase de foco não cria sessão.
- [ ] Matar o app no meio do foco e reabrir recupera o estado e o tempo correto.
- [ ] O índice único parcial impede duas linhas ativas mesmo por corrida.
- [ ] A notificação contínua mostra tempo/disciplina e ações, e some ao concluir.

### R06 — Meta semanal

- [ ] Definir meta em horas reflete em minutos; barra mostra `X h de Y h`.
- [ ] Progresso soma só sessões dentro da janela seg→dom.
- [ ] Cruzar 100% dispara a comemoração uma única vez na semana.
- [ ] Sem meta, a tela mostra CTA para definir.

### R07 — Offline-first

- [ ] App abre e opera com o aparelho em modo avião.
- [ ] Nenhuma dependência de rede no caminho de features do MVP.

### R08 — Exclusão de disciplina

- [ ] Sem pendentes: exclui com confirmação simples.
- [ ] Com pendentes: exige confirmação com a contagem de tarefas afetadas.
- [ ] Após excluir, as tarefas aparecem em "Sem disciplina" e continuam editáveis.
- [ ] Histórico de estudo permanece (sessões no bucket "Sem disciplina").

### R09 — Estatísticas

- [ ] Minutos por disciplina conferem com as sessões da semana.
- [ ] Tarefas concluídas contam só as da semana.
- [ ] Streak com dias consecutivos, tolerando hoje sem sessão ainda.
- [ ] Virada de semana (segunda 00:00 no fuso) zera a janela e o progresso.

### R12/R14 — Dados e testes

- [ ] Seeder só roda em debug/`SEED=true`; release não insere dados.
- [ ] Fixtures separadas, não importadas pelo app.
- [ ] `flutter test` cobre unidade + widget com Drift in-memory e relógio falso.
- [ ] `flutter test integration_test/` cobre o fluxo principal em emulador.
- [ ] Nenhum teste depende de rede.

### R15/R16 — Qualidade e acessibilidade

- [ ] Alvos de toque ≥48×48 dp; atraso e status não dependem só de cor.
- [ ] TalkBack lê disciplina/tarefa/prazo/prioridade/status em cada linha.
- [ ] Tema claro e escuro com contraste AA; números tabulares alinhados.
- [ ] Estados loading/empty/error/partial/success/permission existem por tela.
- [ ] Reduzir movimento (config do sistema) desliga transições decorativas.

### R13/R17 — Entrega

- [ ] README explica problema, stack, como rodar, seeders e limitações.
- [ ] CI roda `flutter analyze`, `flutter test` e build do APK de debug.

## Dependências

- Flutter estável + Android SDK + emulador Android (API 34 recomendado).
- Pacotes: `drift`, `drift_flutter`/`sqlite3_flutter_libs`, `riverpod`,
  `go_router`, `freezed`, `json_serializable` (se necessário), `flutter_local_notifications`,
  `timezone`, `flutter_timezone`, `flutter_foreground_task`, `clock`, `uuid`,
  `intl`. Dev: `drift_dev`, `build_runner`, `mocktail`, `fake_async`,
  `integration_test`.

## Riscos

| Risco | Impacto | Mitigação |
|---|---|---|
| Fabricante mata o foreground service do Pomodoro | Sessão “morre” em background | Persistir estado + recuperar pelo relógio de parede; documentar limitações por OEM |
| Alarmes exatos bloqueados (Android 12+/13+) | Lembrete atrasa ou falha | Fallback inexato + faixa in-app; reagendar em boot/fuso |
| Fuso do aparelho diferente de Fortaleza | Semana/streak “errados” | Fuso injetável e testado; alvo fixo nos testes |
| Índice único parcial não suportado no Drift | Invariante “uma sessão ativa” vaza | Testar SQLite in-memory cedo; validar no scaffold (M1) |
| Recuperação de sessão divergir do timer real | Minutos errados | Um único helper de cálculo, testado com relógio falso |
| Estatística cara em listas grandes | Travamento na tela Progresso | Agregação em SQL (Drift) sobre a janela, não em memória |
| Testar notificação no host | Cobertura fraca | `integration_test` em emulador; unidade cobre a lógica de agendamento |
| Golden tests sensíveis a fonte | Flaky | Fontes empacotadas e fixas; comparar só telas-chave |

## Suposições e decisões

Confirmadas pelo Maestro no Gate 1 (2026-12-10):

1. **Só foco concluído gera sessão.** Fase de foco cancelada/interrompida não
   registra minutos.
2. **`dueAt` é opcional.** Tarefa sem prazo nunca é atrasada, não gera lembretes
   e fica **depois** das tarefas com prazo na ordenação.
3. **Comemoração da meta** é exibida uma vez por semana
   (`lastCelebratedWeekStart`).
4. **Exclusão de tarefa concluída** apenas a remove da lista; não afeta sessões.
5. **Nome de disciplina duplicado** é permitido no banco, com aviso na UI.
6. **Fuso = local do aparelho** (alvo Fortaleza), não fixo em código; testes
   fixados em `America/Fortaleza`.
7. **`StudySession`:** `startedAt` em UTC + `localDate` gravado na escrita;
   mudança de fuso **não** reescreve histórico (trade-off de agregação rápida).

## Matriz de rastreabilidade

| Regra | Requisitos | Testes previstos |
|---|---|---|
| RN3.1 | R01, R11 | Integração CRUD + widget da lista; golden do detalhe |
| RN3.2 | R02 | Integração CRUD + validação |
| RN3.3 | R03 | Unidade de ordenação/atraso + widget com relógio falso |
| RN3.4 | R04 | Unidade de agendamento + integração Android (emulador) |
| RN3.5 | R05 | Unidade da máquina de estados + recuperação + integração do foreground service |
| RN3.6 | R06 | Unidade de janela/progresso + widget + E2E |
| RN3.7 | R07 | Teste de ausência de dependências de rede + E2E offline |
| RN3.8 | R08 | Integração de exclusão + widget de confirmação |
| RN3.9 | R09 | Unidade de agregação/streak + widget do Progresso + E2E |
| Semana/fuso | R10 | Unidade com relógio falso (virada de semana/dia) |
| Dados/testes | R12, R14 | Checklist de seeder + suíte de testes |
| Qualidade | R15, R16, R17 | Auditoria de a11y + CI |
