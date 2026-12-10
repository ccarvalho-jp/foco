# Foco — organizador de estudos

App Android para organizar os estudos por disciplina: prazos, prioridades, sessões
de foco (Pomodoro) e progresso semanal. Funciona **offline**, com os dados no
próprio aparelho.

Este repositório está no **Gate 1 (especificação)**. Ainda não há app rodando — os
artefatos desta fase são a especificação em [`.specs/`](.specs/).

## Problema

Estudante com várias disciplinas perde prazos e não sabe quanto tempo realmente
estudou em cada matéria. Falta um lugar único para prazos, prioridades e tempo de
estudo por disciplina — sem depender de internet nem de conta em nuvem.

## O que o MVP faz

- Disciplinas com nome, cor e professor (opcional).
- Tarefas com prazo, prioridade e status; tarefas atrasadas sobem ao topo sozinhas.
- Lembretes locais 1 dia e 1 hora antes da entrega (configurável).
- Pomodoro (25/5 configurável) com minutos registrados na disciplina.
- Meta semanal única (horas/semana) que zera toda segunda às 00:00.
- Estatísticas da semana: minutos por disciplina, tarefas concluídas e streak.

## Stack

| Camada | Escolha |
|---|---|
| App | Flutter (Dart), Android-only no MVP |
| Dados | Drift + SQLite (offline-first, sem backend/auth/cloud) |
| UI | Material 3 com identidade própria |
| Notificações | Notificações locais nativas + alarmes Android |
| Fuso | `America/Fortaleza` (semana segunda→domingo, reset segunda 00:00) |

## Como rodar

```bash
# Requisitos: Flutter 3.38.x estável, Android SDK e um emulador/parelho Android.
flutter pub get

# Rodar no emulador/parelho Android conectado:
flutter run

# Qualidade:
flutter analyze
flutter test
```

O app é Android-only no MVP. Selecione um dispositivo Android com
`flutter devices` antes de rodar.

> Seeders de demonstração e demais capturas entram nos próximos gates. Nada aqui
> promete o que ainda não existe.

## Capturas

![App rodando no emulador Android — aba Hoje](docs/screenshots/m1-home.png)

M1: scaffold com as quatro abas (Hoje, Disciplinas, Estudar, Progresso) e estado
vazio real.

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
- [ ] Gate 3 — Fatias verticais (RN por RN)
- [ ] Gate 4 — Fechamento
