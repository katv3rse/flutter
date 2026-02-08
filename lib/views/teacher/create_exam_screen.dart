import 'package:flutter/material.dart';
import 'teacher_repo.dart';

class CreateExamScreen extends StatefulWidget {
  final String subjectName;
  const CreateExamScreen({super.key, required this.subjectName});

  @override
  State<CreateExamScreen> createState() => _CreateExamScreenState();
}

class _CreateExamScreenState extends State<CreateExamScreen> {
  static const Color primaryPink = Color(0xFFEC4899);

  final _title = TextEditingController();
  final _duration = TextEditingController(text: "30");

  @override
  void dispose() {
    _title.dispose();
    _duration.dispose();
    super.dispose();
  }

  void _save() {
    if (_title.text.trim().isEmpty) return;

    TeacherRepo.exams.insert(0, {
      "subject": widget.subjectName,
      "title": _title.text.trim(),
      "durationMin": int.tryParse(_duration.text.trim()) ?? 30,
      "createdAt": DateTime.now().toIso8601String(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Exam saved ✅")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Exam • ${widget.subjectName}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _title, decoration: const InputDecoration(labelText: "Exam Title")),
            const SizedBox(height: 12),
            TextField(
              controller: _duration,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Duration (minutes)"),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: primaryPink),
                onPressed: _save,
                child: const Text("Save", style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
