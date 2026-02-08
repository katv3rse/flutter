import 'package:flutter/material.dart';
import 'create_exam_screen.dart';
import 'create_exercise_screen.dart';
import '../../views/teacher/create_question_bank_screen.dart';

enum TeacherProgramType { questionBank, exam, exercise }

extension TeacherProgramTypeText on TeacherProgramType {
  String get label {
    switch (this) {
      case TeacherProgramType.questionBank:
        return "Question Bank";
      case TeacherProgramType.exam:
        return "Exam";
      case TeacherProgramType.exercise:
        return "Exercise";
    }
  }

  String get subtitle {
    switch (this) {
      case TeacherProgramType.questionBank:
        return "Create / manage question bank";
      case TeacherProgramType.exam:
        return "Create MCQ exam";
      case TeacherProgramType.exercise:
        return "Create practice exercises";
    }
  }

  IconData get icon {
    switch (this) {
      case TeacherProgramType.questionBank:
        return Icons.storage_rounded;
      case TeacherProgramType.exam:
        return Icons.assignment_turned_in_rounded;
      case TeacherProgramType.exercise:
        return Icons.checklist_rounded;
    }
  }
}

class TeacherSetupScreen extends StatefulWidget {
  const TeacherSetupScreen({super.key, this.initialType});

  final TeacherProgramType? initialType;

  @override
  State<TeacherSetupScreen> createState() => _TeacherSetupScreenState();
}

class _TeacherSetupScreenState extends State<TeacherSetupScreen> {
  static const Color primaryPink = Color(0xFFEC4899);
  static const Color borderPink = Color(0xFFF8C1D9);

  final List<String> subjects = const [
    "English",
    "Nepali",
    "Mathematics",
    "Science",
    "Social Studies",
    "Health, Population",
    "Moral Education",
    "Computer Science",
  ];

  late String subject;
  late TeacherProgramType type;

  @override
  void initState() {
    super.initState();
    subject = subjects.first;
    type = widget.initialType ?? TeacherProgramType.questionBank;
  }

  void _continue() {
    final s = subject;

    Widget page;
    switch (type) {
      case TeacherProgramType.questionBank:
        page = CreateQuestionBankScreen(subjectName: s);
        break;
      case TeacherProgramType.exam:
        page = CreateExamScreen(subjectName: s);
        break;
      case TeacherProgramType.exercise:
        page = CreateExerciseScreen(subjectName: s);
        break;
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  List<Widget> _buildProgramTypeCards() {
    return TeacherProgramType.values.map((t) {
      final selected = t == type;

      return Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? primaryPink : borderPink),
          color: selected ? const Color(0xFFFFF1F6) : Colors.white,
        ),
        child: RadioListTile<TeacherProgramType>(
          value: t,
          groupValue: type,
          onChanged: (v) {
            if (v == null) return;
            setState(() => type = v);
          },
          activeColor: primaryPink,
          title: Text(t.label, style: const TextStyle(fontWeight: FontWeight.w900)),
          subtitle: Text(t.subtitle),
          secondary: CircleAvatar(
            backgroundColor: primaryPink,
            child: Icon(t.icon, color: Colors.white),
          ),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        title: const Text(
          "Create",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF111827),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Subject card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderPink),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Subject", style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: subject,
                  items: subjects
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => subject = v);
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: borderPink),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Program type card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderPink),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Program Type", style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),

                // ✅ FIXED: no `...map()` spread issue
                Column(children: _buildProgramTypeCards()),
              ],
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            height: 46,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _continue,
              child: const Text(
                "Continue",
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
