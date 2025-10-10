class Evaluation {
  final String title;
  final DateTime dueDate;
  final bool isDone;

  Evaluation({
    required this.title,
    required this.dueDate,
    this.isDone = false,
  });

  String get status {
    final now = DateTime.now();
    if (isDone) return 'Completada';
    if (dueDate.isBefore(now)) return 'Vencida';
    return 'Pendiente';
  }
}
