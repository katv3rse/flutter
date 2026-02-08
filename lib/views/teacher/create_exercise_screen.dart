import 'package:flutter/material.dart';
import 'teacher_repo.dart';

class CreateExerciseScreen extends StatefulWidget {
  final String subjectName;
  const CreateExerciseScreen({super.key, required this.subjectName});

  @override
  State<CreateExerciseScreen> createState() => _CreateExerciseScreenState();
}

class _CreateExerciseScreenState extends State<CreateExerciseScreen> {
  final _title = TextEditingController();
  final _notes = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _save() {
    if (_title.text.trim().isEmpty) return;

    TeacherRepo.exercises.add({
      "subject": widget.subjectName,
      "title": _title.text.trim(),
      "notes": _notes.text.trim(),
      "createdAt": DateTime.now().toIso8601String(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Exercise saved ✅")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exercise • ${widget.subjectName}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _title, decoration: const InputDecoration(labelText: "Exercise Title")),
            const SizedBox(height: 12),
            TextField(controller: _notes, decoration: const InputDecoration(labelText: "Notes / Instruction")),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(onPressed: _save, child: const Text("Save")),
            ),
          ],
        ),
      ),
    );
  }
}
