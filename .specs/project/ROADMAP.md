# ROADMAP — Foco

Atualizado em: 2026-12-10

## Estratégia

Entregar o MVP em fatias verticais verificáveis, cada uma fechando uma regra de
negócio completa (domínio + persistência + UI + teste). Fundação e dados primeiro;
depois tarefas/atraso, lembretes, Pomodoro, meta/estatísticas; por fim hardening,
acessibilidade e E2E em emulador. Cada milestone termina com gate automatizado e
commit coeso.

## Milestones

| ID | Milestone | Escopo | Critério de saída | Status |
|---|---|---|---|---|
| M0 | Especificação | PROJECT, ROADMAP, STATE, spec, design, tasks | Gate 1 revisado pelo Maestro | Concluído — aprovado em 2026-12-10 |
| M1 | Fundação | Scaffold Flutter Android-only, Drift + migrations, tema/identidade M3, navegação por abas, relógio/fuso injetáveis, lint estrito, CI inicial | App sobe no emulador; `flutter analyze`/`flutter test` verdes; banco cria/migra in-memory | Concluído — gate verde em 2026-12-10 (aguardando revisão do Maestro) |
| M2 | Disciplinas e tarefas | CRUD de disciplinas (cor/professor) e tarefas (prazo opcional/prioridade/status); atraso automático (RN3.3); bucket "Sem disciplina"; exclusão com confirmação (RN3.8) | RN3.1/RN3.2/RN3.3/RN3.8 com testes; lista ordena atrasadas no topo | Pendente |
| M3 | Lembretes | Agendamento 1 dia/1 hora, permissão POST_NOTIFICATIONS, fallback in-app, exact alarm + fallback inexato, reagendar em BOOT_COMPLETED e mudança de fuso (RN3.4) | Testes de agendamento com relógio falso + integração Android em emulador | Pendente |
| M4 | Pomodoro | 25/5 configurável, uma sessão ativa, persistência de estado, foreground service, registro de minutos na disciplina (RN3.5) | Sessão sobrevive a kill/background; minutos só em foco concluído | Pendente |
| M5 | Meta e estatísticas | Meta semanal única, barra/comemoração, semana seg→dom + reset segunda 00:00, minutos por disciplina, tarefas concluídas, streak (RN3.6/RN3.9) | Cálculos determinísticos com relógio falso; virada de semana testada | Pendente |
| M6 | Hardening e entrega | E2E do fluxo principal, acessibilidade (TalkBack/contraste/alvos), estados, README final, seeders de debug, tag v0.1.0 | E2E verde em emulador; README reproduz do zero; CI verde | Pendente |

## Dependências entre milestones

```
M0 → M1 → M2 → M3
              ↘ M4 → M5 ↗
M6 depende de todos
```

- M3 (lembretes) depende de M2 (tarefas com prazo).
- M4 (Pomodoro) depende de M2 (disciplinas para registrar minutos) e M1 (persistência).
- M5 (meta/estatísticas) depende de M4 (sessões) e M2 (tarefas concluídas).
- M6 depende de M3, M4 e M5.

## Backlog v2 (não iniciar)

- Sincronização em nuvem e multi-dispositivo (opcional, com opt-in explícito).
- iOS e Web.
- Repetição de tarefas, subtarefas, anexos.
- Metas múltiplas / por disciplina e histórico de metas.
- Estatísticas mensais/anuais e exportação.
- Widgets de home screen e Wear OS.
- Repetição da última sessão de foco / presets de Pomodoro.
- Temas extras além de claro/escuro.

## Regras de execução

- Um commit por diff coeso; mensagem no imperativo e escopo claro
  (`feat(pomodoro): ...`, `test(streak): ...`, `chore(infra): ...`).
- Nenhuma feature começa sem task correspondente em `features/mvp/tasks.md`.
- Gate de cada task (comando local) precisa passar antes do commit.
- Regra de negócio sempre no domínio, com teste; a UI não recalcula.
- Dados de demonstração apenas via seeder explícito (debug/`SEED=true`); fixtures
  de teste separadas.
- Decisão de produto/arquitetura nova passa pelo Maestro antes de implementar.
