# Foco — organizador de estudos

App Android para organizar os estudos por disciplina: prazos, prioridades, sessões
de foco (Pomodoro) e progresso semanal. Funciona **100% offline**, com os dados no
próprio aparelho — sem backend, login ou nuvem.

Entrega do MVP: `v0.1.0` (Android-only).

## Problema

Estudante com várias disciplinas perde prazos e não sabe quanto tempo realmente
estudou em cada matéria. Falta um lugar único para prazos, prioridades e tempo de
estudo por disciplina — sem depender de internet nem de conta em nuvem.

## O que o MVP faz

- **Disciplinas** com nome, cor e professor (opcional).
- **Tarefas** com prazo opcional, prioridade e status; as atrasadas sobem ao topo
  sozinhas e tarefas sem prazo nunca atrasam.
- **Lembretes locais** 1 dia e 1 hora antes da entrega (configurável; a
  notificação é reforço, a lista é a verdade).
- **Pomodoro** (25/5 configurável) com foreground service; só o foco **concluído**
  registra minutos na disciplina.
- **Meta semanal** única (horas/semana) que zera toda segunda às 00:00 locais.
- **Estatísticas da semana**: minutos por disciplina, tarefas concluídas e streak
  (dias consecutivos com foco concluído).
- **Acessibilidade**: rótulos TalkBack nas linhas/anéis, alvos ≥48 dp, contraste
  WCAG 2.2 AA e respeito ao "remover animações" do sistema.

## Stack

| Camada | Escolha |
|---|---|
| App | Flutter 3.38.5 / Dart 3.10 (Android-only no MVP) |
| Estado | Riverpod 2.6 (providers explícitos, sem codegen) |
| Dados | Drift 2.31 + SQLite (offline-first, migrations versionadas) |
| UI | Material 3 com identidade própria ("papel e tinta") |
| Notificações | `flutter_local_notifications` + alarmes Android |
| Pomodoro | `flutter_foreground_task` (contagem sobrevive a background/kill) |
| Fuso | `America/Fortaleza` (semana segunda→domingo), relógio e fuso injetáveis |

## Capturas

| Hoje (tarefas) | Progresso |
|---|---|
| ![Aba Hoje com tarefas, atraso e lembretes](docs/screenshots/home.png) | ![Aba Progresso com meta, minutos e streak](docs/screenshots/progress.png) |

| Disciplinas | Estudar (Pomodoro) |
|---|---|
| ![Lista de disciplinas com cor e professor](docs/screenshots/disciplines.png) | ![Tela do Pomodoro](docs/screenshots/pomodoro.png) |

## Como rodar do zero

Requisitos: Flutter **3.38.5** (Dart 3.10), Android SDK e um emulador/parelho
Android. A versão do Flutter é fixada de propósito: o `flutter_localizations` do
SDK exige `intl 0.20.2`, e uma stable mais nova pediria `intl ^0.20.3`.

```bash
flutter --version          # confirme 3.38.5
flutter pub get
flutter devices            # selecione um dispositivo Android
flutter run                # build de debug com dados de demonstração
```

O app é **Android-only** no MVP. Não há deploy web; a entrega é o APK/AAB.

### Build de release

```bash
flutter build apk --release      # build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle --release # build/app/outputs/bundle/release/app-release.aab
```

O build de release usa a assinatura de debug apenas como placeholder local. Para
publicar, configure um keystore próprio em `android/key.properties` (fora do
versionamento) e ajuste `android/app/build.gradle.kts`; nenhum segredo ou keystore
vive no repositório.

## Seeders (dados de demonstração)

Em build de **debug** o app insere um conjunto coerente de disciplinas, tarefas e
sessões de estudo (relativo à data atual, idempotente). Em **release** nada é
inserido, a menos que se passe `--dart-define=SEED=true`:

```bash
flutter run --dart-define=SEED=true
```

O guard é a função pura `resolveSeedEnabled`; as fixtures vivem em `test/fixtures/`
e nunca são importadas por `lib/`.

## Testes

```bash
flutter analyze                    # lints estritos (strict-casts/inference/raw-types)
flutter test                       # unit + widget + a11y + golden
flutter test test/widget/a11y      # semântica TalkBack, contraste AA, fonte 200%, movimento
flutter test integration_test      # E2E no emulador/parelho conectado
```

O E2E (`integration_test/main_flow_test.dart`) percorre o fluxo principal em um
banco em memória — criar disciplina → criar tarefa → iniciar foco → concluir →
minutos na disciplina e na meta → concluir tarefa → estatística e streak — sem
rede. Ele usa um relógio controlável e um foreground service neutro para rodar
determinístico em segundos.

## Arquitetura

```
lib/
  app/        # MaterialApp, router, tema, providers, motion/a11y
  core/       # clock, fuso, semana, formatação, ids
  data/       # Drift (tabelas, mappers), repositórios, notificações, Pomodoro
  domain/     # modelos imutáveis e regras puras (ordering, streak, stats, máquina Pomodoro)
  features/   # tarefas, disciplinas, pomodoro, progresso, settings, widgets comuns
  dev/        # seeder de debug
```

Decisões e trade-offs: [`.specs/project/STATE.md`](.specs/project/STATE.md).

## Limitações conhecidas (MVP)

- **Android-only.** Sem iOS/web nesta versão.
- **Foreground service e alarmes variam por fabricante (OEM).** Otimizações de
  bateria de alguns aparelhos podem atrasar/cortar a notificação do Pomodoro e os
  lembretes; o alvo do MVP é o comportamento do AOSP/Pixel.
- **Fuso fixo em `America/Fortaleza`** para semana, `local_date` e streak. A
  mudança de fuso não reescreve histórico; sessões guardam um snapshot local.
- **Sem deploy público** (decisão do Maestro): a entrega é o repositório + APK/AAB.
- **Sem telemetria** e sem backup em nuvem (dados só no aparelho).
- **Fontes do sistema** (IBM Plex empacotada fica para o refinamento de design).
- A assinatura de release no CI/repo é placeholder; publicar exige keystore próprio.

## Especificação

- [`.specs/project/PROJECT.md`](.specs/project/PROJECT.md) — visão, escopo e stack.
- [`.specs/project/ROADMAP.md`](.specs/project/ROADMAP.md) — milestones e entrega.
- [`.specs/project/STATE.md`](.specs/project/STATE.md) — decisões e bloqueios.
- [`.specs/features/mvp/spec.md`](.specs/features/mvp/spec.md) — requisitos e RN3.1–RN3.9.
- [`.specs/features/mvp/design.md`](.specs/features/mvp/design.md) — arquitetura e modelo de dados.
- [`.specs/features/mvp/tasks.md`](.specs/features/mvp/tasks.md) — tarefas com gates.

## Status

- [x] Gate 1 — Especificação
- [x] Gate 2 — Scaffold/Fundação (M1)
- [x] Gate 3 — Fatias verticais (M2–M5: disciplinas, tarefas, lembretes, Pomodoro, progresso)
- [x] Gate 4 — Fechamento (M6: acessibilidade, E2E, README, release `v0.1.0`)
