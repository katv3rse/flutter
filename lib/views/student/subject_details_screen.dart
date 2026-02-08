import 'package:flutter/material.dart';
import 'subject_exams_page.dart';
import 'subject_exercises_page.dart';

class SubjectDetailsScreen extends StatelessWidget {
  final String subjectName;
  const SubjectDetailsScreen({super.key, required this.subjectName});

  static const pink = Color(0xFFEC4899);
  static const lightPink = Color(0xFFFCE7F3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subjectName)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _card(
              title: "Exercises (PDF)",
              subtitle: "Open PDF worksheet for $subjectName",
              icon: Icons.picture_as_pdf_rounded,
              buttonText: "Open Exercises",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SubjectExercisesPage(subjectName: subjectName)),
              ),
            ),
            const SizedBox(height: 12),
            _card(
              title: "Exams (MCQ)",
              subtitle: "Start MCQ exam for $subjectName",
              icon: Icons.assignment_rounded,
              buttonText: "Open Exams",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SubjectExamsPage(subjectName: subjectName)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required String title,
    required String subtitle,
    required IconData icon,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFBCFE8)),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: lightPink, borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: pink),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
              const SizedBox(height: 6),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
            ]),
          ),
          const SizedBox(width: 10),
          SizedBox(
            height: 42,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: pink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(buttonText, style: const TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }
}
