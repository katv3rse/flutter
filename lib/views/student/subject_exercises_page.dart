import 'package:flutter/material.dart';
import '../../data/exercise_bank.dart';
import 'exercise_pdf_screen.dart';

class SubjectExercisesPage extends StatelessWidget {
  final String subjectName;
  const SubjectExercisesPage({super.key, required this.subjectName});

  @override
  Widget build(BuildContext context) {
    // ✅ Always load 10 exercise questions per subject
    final questions = exerciseBank[subjectName] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text("$subjectName Exercises")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: questions.isEmpty
            ? const Center(
          child: Text(
            "No exercises found for this subject",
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
                "$subjectName Worksheet",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "PDF Worksheet • ${questions.length} Questions",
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
                        builder: (_) => ExercisePdfScreen(
                          title: "$subjectName Exercise",
                          subject: subjectName,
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
                    "Open PDF",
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
