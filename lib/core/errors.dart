/// Domain errors are typed and carry a stable [code] the UI can map to a
/// message. Business rules never throw raw strings.
sealed class DomainException implements Exception {
  const DomainException(this.code, this.message);

  /// Stable, machine-readable code (also used by tests).
  final String code;

  /// Human-readable, pt-BR message (sentence case).
  final String message;

  @override
  String toString() => '$runtimeType($code): $message';
}

/// RN3.5 — only one Pomodoro session may be active at a time.
final class SessionAlreadyActive extends DomainException {
  const SessionAlreadyActive()
      : super('SESSION_ALREADY_ACTIVE', 'Já existe uma sessão de foco ativa.');
}

/// RN3.5 — a session needs a discipline (or an explicit "Sem disciplina").
final class DisciplineRequired extends DomainException {
  const DisciplineRequired()
      : super('DISCIPLINE_REQUIRED', 'Escolha uma disciplina para começar.');
}

/// RN3.8 — deleting a discipline with pending tasks needs confirmation.
final class ConfirmationRequired extends DomainException {
  const ConfirmationRequired()
      : super('CONFIRMATION_REQUIRED', 'Confirmação necessária para continuar.');
}
