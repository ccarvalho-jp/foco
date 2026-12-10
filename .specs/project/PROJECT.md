# PROJECT — Foco

Atualizado em: 2026-12-10
Status: Gate 1 aprovado em 2026-12-10 (spec/design/tasks). Implementação (M1) bloqueada até haver modelo com cota.

## Visão

Um organizador de estudos que cabe no bolso: prazos sob controle, tempo de foco
medido de verdade e progresso por disciplina — funcionando **offline**, sem conta
e sem nuvem.

## Problema real

O estudante com várias disciplinas perde prazos e **não sabe quanto tempo
realmente estudou** em cada matéria. Planner de papel não mede tempo; apps de
tarefa não medem foco; apps de Pomodoro não organizam prazos por disciplina. O
Foco junta as três coisas num app local, rápido e silencioso.

## Público e proposta de valor

- **Público:** estudante de graduação/pós com 3+ disciplinas simultâneas, que
  estuda no celular entre aulas e à noite.
- **Proposta:** um único lugar para disciplina + prazo + prioridade + tempo de
  foco, com meta semanal e estatísticas reais.
- **Diferencial:** offline-first de verdade (nenhuma feature depende de rede ou
  conta), foco medido por disciplina e um registro honesto do que foi (ou não)
  estudado — sem gamificação vazia.

## Escopo do MVP

1. CRUD de disciplinas (nome, cor, professor opcional); a cor identifica a
   disciplina em toda a interface.
2. CRUD de tarefas (título, disciplina, prazo opcional, prioridade alta/média/baixa,
   status pendente/em andamento/concluída).
3. Atraso automático: vencida e não concluída → atrasada, no topo da lista.
4. Lembretes locais 1 dia e 1 hora antes da entrega, configuráveis, com fallback
   in-app quando não há permissão de notificação.
5. Pomodoro 25/5 configurável, **uma sessão ativa por vez**, que sobrevive a
   background/kill e registra os minutos na disciplina.
6. Meta semanal única (horas/semana) com barra de progresso e comemoração.
7. Estatísticas da semana: minutos por disciplina, tarefas concluídas e streak.
8. Bucket "Sem disciplina" para tarefas e sessões órfãs (disciplina excluída).

## Fora do escopo (v1)

- iOS, Web e Desktop. **Android-only** no MVP.
- Backend, autenticação, conta, sincronização em nuvem, multi-dispositivo.
- Compartilhamento, turmas, professores com login, notificações push remotas.
- Repetição de tarefas, subtarefas, anexos, anotações ricas.
- Metas múltiplas, metas por disciplina, histórico de metas antigas.
- Gamificação além da meta/streak (pontos, badges, rankings).
- Widgets de home screen e Wear OS.
- Estatísticas além da semana (mensal/anual), exportação de relatórios.

## Princípios de produto

- **Offline por padrão:** o app abre e funciona sem rede; nada de estados de
  "carregando do servidor".
- **O dado do usuário é do usuário:** tudo no aparelho, sem telemetria, sem
  analytics de terceiros no MVP.
- **Honestidade de tempo:** só conta minuto de sessão de foco **concluída**
  (RN3.5); nunca inflar estatística.
- **Regra de negócio no domínio, não na UI:** atraso, streak, semana, meta e
  exclusão vivem em casos de uso testáveis; a UI só apresenta.
- **Dados de demonstração separados:** seeders só em debug ou
  `--dart-define=SEED=true`; nenhum dado fixo em produção.

## Stack

| Camada | Escolha |
|---|---|
| App | Flutter (Dart 3), Material 3 com identidade própria |
| Plataforma | Android-only no MVP (minSdk definido no scaffold) |
| Dados | Drift + SQLite (offline-first) |
| Estado | Riverpod (providers explícitos, sem codegen) |
| Navegação | GoRouter (`StatefulShellRoute` para as abas) |
| Notificações | `flutter_local_notifications` + `timezone` |
| Pomodoro em background | `flutter_foreground_task` (foreground service) |
| Tempo/fuso | `timezone` (alvo `America/Fortaleza`) + `clock` injetável |
| Testes | `flutter_test`, Drift in-memory, `mocktail`, `fake_async`/`clock`, `integration_test` |
| CI | GitHub Actions |

## Restrições

- Sem dependência de rede em nenhuma feature do MVP (RN3.7).
- Sem permissões além das necessárias: notificações, alarmes e foreground
  service do Pomodoro.
- Toda regra de tempo (semana, streak, atraso) usa um **relógio injetável** e o
  fuso local do aparelho (alvo `America/Fortaleza`) — nada de `DateTime.now()`
  espalhado.
- Exclusão de disciplina é a única operação destrutiva que move dados; exige
  confirmação quando há tarefas pendentes (RN3.8).
- Notificação é um **reforço**, nunca a fonte da verdade: a lista de tarefas
  mostra prazos com ou sem permissão.

## Métricas de sucesso

- Fluxo E2E principal passa: criar disciplina → criar tarefa → iniciar foco →
  concluir → minutos aparecem na disciplina e na meta → concluir tarefa →
  estatística e streak corretos.
- 100% das RN3.1–RN3.9 cobertas por teste automatizado (unit/widget/integration)
  ou E2E em emulador.
- Virada de semana (segunda 00:00) e cálculo de streak determinísticos com
  relógio falso e fuso `America/Fortaleza`.
- Nenhuma feature quebra sem rede; nenhum dado fixo de produção.
- Acessibilidade: fluxos principais sem violação crítica de TalkBack/contraste.

## Documentos relacionados

- `/home/pablojonh/Projetos/Teste-Pessoal/docs/regras-de-negocio.md` (fonte de verdade externa, seção 3)
- `/home/pablojonh/Projetos/Teste-Pessoal/docs/SKILLS.md` (pack de skills obrigatório)
- `.specs/features/mvp/spec.md`
- `.specs/features/mvp/design.md`
- `.specs/features/mvp/tasks.md`
- `.specs/project/ROADMAP.md`
- `.specs/project/STATE.md`
