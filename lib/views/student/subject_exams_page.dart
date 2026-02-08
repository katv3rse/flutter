import 'package:flutter/material.dart';
import '../../data/exam_bank.dart';
import 'mcq_exam_screen.dart';

class SubjectExamsPage extends StatelessWidget {
  final String subjectName;
  const SubjectExamsPage({super.key, required this.subjectName});

  @override
  Widget build(BuildContext context) {
    // ✅ Always load 10 questions per subject
    final questions = examBank[subjectName] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text("$subjectName Exam")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: questions.isEmpty
            ? const Center(
          child: Text(
            "No questions found for this subject",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        )
            : Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFFBCFE8)),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$subjectName Final Exam",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "10 MCQs • No Time Limit",
                style: const TextStyle(
                  color: Color(0xFFEC4899),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => McqExamScreen(
                          title: "$subjectName Exam",
                          questions: questions,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEC4899),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Start Exam",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
