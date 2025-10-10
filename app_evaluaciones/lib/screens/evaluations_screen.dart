import 'package:flutter/material.dart';
import '../models/evaluation.dart';
import '../widgets/evaluation_item.dart';

class EvaluationsScreen extends StatelessWidget {
  EvaluationsScreen({super.key});

  final List<Evaluation> evaluations = [
    Evaluation(title: 'Matemáticas', dueDate: DateTime(2025, 10, 12)),
    Evaluation(title: 'Historia', dueDate: DateTime(2025, 10, 5), isDone: true),
    Evaluation(title: 'Inglés', dueDate: DateTime(2025, 10, 8)),
    Evaluation(title: 'Ciencias', dueDate: DateTime(2025, 10, 10)),
    Evaluation(title: 'Educación Física', dueDate: DateTime(2025, 9, 30)),
  ];

  @override
  Widget build(BuildContext context) {
    evaluations.sort((a, b) => a.dueDate.compareTo(b.dueDate));

    return Scaffold(
      appBar: AppBar(title: const Text('Evaluaciones')),
      body: ListView.builder(
        itemCount: evaluations.length,
        itemBuilder: (context, index) {
          return EvaluationItem(evaluation: evaluations[index]);
        },
      ),
    );
  }
}
