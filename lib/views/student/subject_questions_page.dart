import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/student_viewmodel.dart';

class SubjectQuestionPage extends StatelessWidget {
  final String subject;
  const SubjectQuestionPage({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    final studentVM = Provider.of<StudentViewModel>(context);
    final questions = studentVM.getQuestionBankBySubject(subject);

    return Scaffold(
      appBar: AppBar(
        title: Text('$subject - Question Bank'),
      ),
      body: ListView.builder(
        itemCount: questions.length,
        itemBuilder: (_, index) {
          final q = questions[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Q${index + 1}: ${q.questionText}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 6),
                    ...List.generate(
                        q.options.length,
                            (i) => Text('• ${q.options[i]}',
                            style: const TextStyle(fontSize: 14))),
                  ]),
            ),
          );
        },
      ),
    );
  }
}
