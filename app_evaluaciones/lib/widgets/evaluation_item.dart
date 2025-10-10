import 'package:flutter/material.dart';
import '../models/evaluation.dart';

class EvaluationItem extends StatelessWidget {
  final Evaluation evaluation;

  const EvaluationItem({super.key, required this.evaluation});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(evaluation.title),
        subtitle: Text('Fecha de entrega: ${evaluation.dueDate.toLocal().toString().split(' ')[0]}'),
        trailing: Text(
          evaluation.status,
          style: TextStyle(
            color: evaluation.status == 'Completada'
                ? Colors.green
                : evaluation.status == 'Vencida'
                    ? Colors.red
                    : Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
