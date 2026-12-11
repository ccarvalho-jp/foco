# STATE — Foco

Atualizado em: 2026-12-11

## Decisões técnicas

| Data | Decisão | Justificativa | Trade-off | Revisar em |
|---|---|---|---|---|
| 2026-12-10 | Flutter/Dart, Android-only no MVP | Stack fechada pelo Maestro; um alvo só reduz superfície (permissões, alarmes, foreground service) | Sem iOS/Web no MVP | v2 |
| 2026-12-10 | Drift + SQLite, offline-first, sem backend/auth/cloud | RN3.7; dados no aparelho; sem custo de infra | Sem multi-dispositivo nem backup remoto | v2 |
| 2026-12-10 | Estado com Riverpod (providers explícitos, sem codegen) | Testável, DI simples, sem geração extra de código além do Drift | Mais boilerplate que codegen | M1 |
| 2026-12-10 | Domínio com entidades imutáveis (freezed) separadas das tabelas Drift | Domínio testável e desacoplado da persistência; mappers explícitos | Camada de mapeamento a manter | M2 |
| 2026-12-10 | `clock` + `timezone` injetáveis; fuso alvo `America/Fortaleza` | Torna semana/streak/atraso determinísticos em teste | Passar o clock por toda parte | M5 |
| 2026-12-10 | Semana segunda→domingo, reset da meta segunda 00:00 local | Decisão do Maestro; janela `[seg 00:00, seg+1 00:00)` | Semana fixa, sem escolha do usuário | v2 |
| 2026-12-10 | Streak = dias consecutivos (locais) com ≥1 sessão de foco concluída | RN3.9; usa a data local da conclusão da sessão | Pode “quebrar” à meia-noite se o usuário estudar tarde | M5 |
| 2026-12-10 | "Sem disciplina" = `disciplineId = NULL` (bucket, não entidade) | RN3.8 e decisão do Maestro; simples e rastreável | Tarefas órfãs perdem a cor da disciplina excluída | M2 |
| 2026-12-10 | Exclusão de disciplina via `ON DELETE SET NULL` + gate de confirmação na UI/domínio | Tarefas nunca somem; vão para "Sem disciplina" (RN3.8) | Sem histórico da disciplina excluída | v2 |
| 2026-12-10 | Pomodoro: só foco **concluído** gera `StudySession`; fase interrompida não conta | RN3.5 ("ao concluir, os minutos são registrados"); evita estatística inflada | Usuário pode perder minutos estudados antes de parar | Revisão do Maestro |
| 2026-12-10 | Estado do Pomodoro persistido em tabela + foreground service | Sobreviver a background/kill (decisão do Maestro) | Mais complexidade nativa (Android) | M4 |
| 2026-12-10 | Uma sessão ativa por vez garantida por índice único parcial no SQLite | Invariante de RN3.5 imposta no banco, não só na UI | Precisa de índice parcial custom no Drift | M4 |
| 2026-12-10 | `flutter_local_notifications` + `zonedSchedule`; exact com fallback inexato | Nativo, maduro, cobre agendar/reagendar e timezone | Comportamento de alarme varia por fabricante | M3 |
| 2026-12-10 | Reagendar em BOOT_COMPLETED e `ACTION_TIMEZONE_CHANGED` (receiver próprio) + no start do app | Decisão do Maestro; alarmes não sobrevivem a reboot sozinhos | Receiver nativo a manter | M3 |
| 2026-12-10 | Sem permissão de notificação → faixa in-app na lista de tarefas | RN3.4; notificação é reforço, lista é a verdade | Usuário pode não notar a faixa | M3 |
| 2026-12-10 | Meta armazenada em minutos; UI aceita horas (passo 0.5) | Evita erro de ponto flutuante na soma | Conversão na borda da UI | M5 |
| 2026-12-10 | Seeders só em `kDebugMode` ou `--dart-define=SEED=true`; fixtures em `test/` | Regra geral do portfólio; nada fixo em produção | Seeder não roda em release de propósito | M6 |
| 2026-12-10 | Sem telemetria/analytics no MVP | Privacidade e simplicidade | Sem métricas de uso remotas | v2 |
| 2026-12-10 | Deploy adiado; entrega local + README | Decisão do Maestro em 2026-12-09 | Sem link público no portfólio por ora | v2 |
| 2026-12-10 | `dependency_overrides: path_provider_foundation 2.5.1` | O 2.6.0 puxa `objective_c`, cujo build hook nativo quebra o `build_runner` no Dart 3.10 | Override de uma impl iOS/macOS que não compila no Android; remover quando o build_runner suportar hooks | Reavaliar no upgrade do Flutter |
| 2026-12-10 | Loader de `libsqlite3.so.0` no harness de teste | O host só tem o soname runtime; o app Android usa `sqlite3_flutter_libs` | Específico de host, isolado em `test/support/db.dart` | CI |
| 2026-12-10 | `intl` fixado em 0.20.2 + `flutter_localizations` | O `flutter_localizations` do SDK exige `intl` 0.20.2 | Sem subir `intl` até atualizar o Flutter | Upgrade do Flutter |
| 2026-12-10 | Fonte do sistema no M1 (tabular figures) | Evita download de fontes no scaffold; identidade já vem de cor/tipografia/escala | IBM Plex Sans/Mono empacetadas ficam para o refinamento de design | M6 |

## Decisões de design (fonte: draft Front #3, revisado)

| Data | Decisão | Justificativa | Trade-off | Revisar em |
|---|---|---|---|---|
| 2026-12-10 | Direção "papel e tinta"; um acento terracota-tinta `#B4451E` sobre neutros quentes | Identidade própria, longe do AI-slop (sem roxo/glassmorphism) | Acento forte exige disciplina de uso | M1/M6 |
| 2026-12-10 | Assinatura: "lombada" de cor (tick 4dp) por disciplina em cada linha | A cor identifica a disciplina (RN3.1) sem pintar o chrome | Disciplinas sem cor viram cinza "Sem disciplina" | M2 |
| 2026-12-10 | Tipografia IBM Plex Sans + IBM Plex Mono (números tabulares) | Números de tempo legíveis e alinhados | Duas famílias a empacotar | M1 |
| 2026-12-10 | Atraso e status nunca só por cor (selo textual + ícone) | WCAG 2.2 AA | Mais densidade visual | M6 |

## Bloqueios ativos

| ID | Bloqueio | Impacto | Responsável | Status |
|---|---|---|---|---|
| B01 | Revisão do Gate 1 pelo Maestro | Impede iniciar M1 | Maestro | Fechado — aprovado em 2026-12-10 |
| B02 | Emulador Android disponível para integração de notificações/alarmes e E2E | Sem ele, M3/M4/M6 ficam sem validação de dispositivo | João Pedro | Fechado — Pixel_3a (API 36) headless usado no E2E (`integration_test`) e nas capturas |
| B03 | Chats de delegação Infra #3 / Back #3 ocupados com SciWrite M1 e com "Free usage limit reached" | Drafts dessas lanes não chegaram; foram feitos pelo agente Foco | João Pedro / Maestro | Aberto |
| B04 | Cota dos modelos free do OpenCode esgotada | Impede iniciar M1 via agente | João Pedro | Fechado — modelo Token Harbor (free com cota); M1 executado em 2026-12-10 |

## Lições aprendidas

- 2026-12-10 — `maestri ask --batch` confirmou o padrão: **Front #3** entregou draft
  de UI/UX útil (incorporado ao design). **Infra #3 e Back #3** estavam presos no
  SciWrite M1 e bateram em "Free usage limit reached"; o draft dessas lanes foi
  feito pelo próprio agente Foco. Para drafts longos, pedir arquivo próprio e
  resposta curta funciona melhor que resposta inline (clipping).
- 2026-12-10 — Regras de tempo (semana, streak, atraso) precisam de um **relógio e
  fuso injetáveis** desde o scaffold, senão viram testes flaky no fim.
- 2026-12-10 — Os chats Infra/Back/Front #3 são **compartilhados entre projetos**:
  entregaram os arquivos do Foco e voltaram ao SciWrite. Instruir sempre o caminho
  absoluto do projeto e tratar a resposta como entrega de arquivos (o agente Foco
  revisa, integra e commita). Não depender de eles ficarem ociosos.
- 2026-12-10 — `build_runner` no Dart 3.10 quebra com build hooks nativos
  (`objective_c` via `path_provider_foundation` 2.6.0); o override para 2.5.1
  destrava. Testes de host precisam apontar `libsqlite3.so.0`.
- 2026-12-11 — O CI precisa **fixar `flutter-version: 3.38.5`**: uma stable mais
  nova exige `intl ^0.20.3`, que conflita com o `intl 0.20.2` do
  `flutter_localizations`. O pin resolve e não deve ser removido sem subir o
  `intl` junto.
- 2026-12-11 — `disableAnimations` do sistema deve zerar as **durações** das
  rotas (`PageTransitionsBuilder.transitionDuration`), não só trocar o builder;
  `MaterialPageRoute` lê a duração do builder do tema. Bottom sheets/dialogs
  recebem `AnimationStyle.noAnimation`.
- 2026-12-11 — A11y: `Semantics(container: true, excludeSemantics: true, onTap:)`
  produz **um** nó acionável por controle (checkbox, linha, anel), evitando que o
  TalkBack leia o texto duas vezes. Alvos de 48 dp e fonte 200% sem corte exigem
  `SingleChildScrollView` em estados vazios/sheets e `isExpanded: true` nos
  `DropdownButtonFormField`.
- 2026-12-11 — E2E no emulador é determinístico com (a) banco em memória, (b)
  `clockProvider` mutável e (c) foreground service neutro; sem rede e em segundos.
  O AVD precisa de espaço livre para instalar o APK de debug (~190 MB).

## Deferred ideas

- Sincronização em nuvem — motivo: v2 declarada; não é requisito do MVP.
- iOS/Web — motivo: Android-only decidido pelo Maestro.
- Metas múltiplas/por disciplina — motivo: RN3.6 pede meta única.
- Recuperar minutos de foco interrompido — motivo: RN3.5 fala em "ao concluir";
  reavaliar com o Maestro.
- Widgets de home screen — motivo: complexidade nativa fora do MVP.

## Preferências do operador

- Português brasileiro; respostas curtas e diretas.
- Commits pequenos, mensagem clara, desde o primeiro dia.
- Nenhum dado de teste fixo no código; seeders/fixtures separados.
- Decisões de produto/arquitetura passam pelo Maestro antes de implementar.
- Repo público `ccarvalho-jp/foco`; pasta local `~/Projetos/Teste-Pessoal/Foco`.
- Não tocar nos projetos EstoquePro/SciWrite.
- Preferir agentes/skills do ECC (`../skills`, `../.opencode/skills`); UI/UX usa
  `unslop` + `frontend-design-direction` + `design-system` + `accessibility`.

## Sessão atual

**Última atividade:** 2026-12-11
**Feature em progresso:** MVP **concluído** — T02–T27, tag `v0.1.0` publicada; CI verde.
**Próxima ação:** revisão do Maestro no Gate final (T27). Depois: refinamento de
design (IBM Plex empacotada) e v2 (iOS/Web, nuvem, metas por disciplina) ficam
fora deste MVP.
**Contexto a carregar:** `PROJECT.md`, `features/mvp/spec.md`, `features/mvp/design.md`,
`features/mvp/tasks.md`, `features/mvp/design.md` (tokens) e `STATE.md`.

## Decisões do Gate 1 (2026-12-10)

- Pomodoro: só fase de foco **concluída** gera StudySession; cancelar/interromper não registra minutos.
- `dueAt` **opcional**: tarefa sem prazo nunca é atrasada e não gera lembretes; na ordenação fica após as tarefas com prazo. **Aplicado em spec/design/tasks em 2026-12-10 (antes do M1).**
- Comemoração da meta 1x por semana via `last_celebrated_week_start`.
- Fuso: local do aparelho (alvo `America/Fortaleza`), injetável; testes fixos em America/Fortaleza.
- StudySession: `startedAt` UTC + `localDate` snapshot na escrita; mudança de fuso não reescreve histórico.
