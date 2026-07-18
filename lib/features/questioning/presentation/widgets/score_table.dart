import 'package:flutter/material.dart';

import '../../../../core/utils/duration_format.dart';
import '../../domain/session_state.dart';

class ScoreTable extends StatelessWidget {
  final List<AnswerRecord> answers;

  const ScoreTable({super.key, required this.answers});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: const [
        DataColumn(label: Text('Question')),
        DataColumn(label: Text('Your answer')),
        DataColumn(label: Text('Correct')),
        DataColumn(label: Text('Result')),
        DataColumn(label: Text('Time')),
      ],
      rows: [
        for (final answer in answers)
          DataRow(cells: [
            DataCell(Text('${answer.pair.a} × ${answer.pair.b}')),
            DataCell(Text('${answer.givenAnswer}')),
            DataCell(Text('${answer.correctAnswer}')),
            DataCell(Icon(
              answer.isCorrect ? Icons.check_circle : Icons.cancel,
              color: answer.isCorrect ? Colors.green : Colors.red,
            )),
            DataCell(Text(formatResponseTime(answer.responseTimeMs))),
          ]),
      ],
    );
  }
}
