/// Expected shape of the T23 dev seed. Test-only fixture: nothing under `lib/`
/// may import this file.
library;

const List<String> seededDisciplineNames = <String>['Matemática', 'Biologia'];

const List<String> seededTaskTitles = <String>[
  'Lista de exercícios — funções',
  'Resumo de fotossíntese',
  'Revisar prova de geometria',
  'Organizar material de estudo',
];

const int seededSessionCount = 3;
const int seededTotalMinutes = 100;
const int seededDoneTasks = 1;
const int seededPendingTasks = 3;
