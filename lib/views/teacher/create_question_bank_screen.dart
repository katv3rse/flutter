import 'package:flutter/material.dart';
import 'teacher_repo.dart';

class CreateQuestionBankScreen extends StatefulWidget {
  final String subjectName;
  const CreateQuestionBankScreen({super.key, required this.subjectName});

  @override
  State<CreateQuestionBankScreen> createState() => _CreateQuestionBankScreenState();
}

class _CreateQuestionBankScreenState extends State<CreateQuestionBankScreen> {
  static const Color primaryPink = Color(0xFFEC4899);

  final _title = TextEditingController();
  final _year = TextEditingController(text: "2026");
  final _desc = TextEditingController();

  final programTypes = const ["Science", "Management", "Humanities"];
  final classes = const ["10th Grade", "11th Grade", "12th Grade"];
  final subjects = const ["Physics", "Chemistry", "Mathematics", "English", "Nepali"];

  String? programType;
  String? className;
  String? subject;
  String status = "Draft";

  @override
  void initState() {
    super.initState();
    // default dropdowns
    programType = programTypes.first;
    className = classes.first;
    subject = subjects.first;
  }

  @override
  void dispose() {
    _title.dispose();
    _year.dispose();
    _desc.dispose();
    super.dispose();
  }

  void _save() {
    if (_title.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a title")),
      );
      return;
    }

    TeacherRepo.questionBanks.insert(0, {
      "title": _title.text.trim(),
      "year": _year.text.trim(),
      "programType": programType ?? "",
      "className": className ?? "",
      "subject": subject ?? widget.subjectName,
      "description": _desc.text.trim(),
      "status": status == "Active" ? "active" : "draft",
      "questionsCount": 0,
      "createdAt": DateTime.now().toIso8601String(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Question Bank saved ✅")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      appBar: AppBar(
        title: const Text("Create Question Bank"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: "Title (e.g., Midterm Examination 2026)"),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _year,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Year"),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: programType,
            items: programTypes.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
            onChanged: (v) => setState(() => programType = v),
            decoration: const InputDecoration(labelText: "Program Type"),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: className,
            items: classes.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (v) => setState(() => className = v),
            decoration: const InputDecoration(labelText: "Class"),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: subject,
            items: subjects.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => subject = v),
            decoration: InputDecoration(labelText: "Subject (default: ${widget.subjectName})"),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _desc,
            maxLines: 3,
            decoration: const InputDecoration(labelText: "Description"),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: status,
            items: const [
              DropdownMenuItem(value: "Draft", child: Text("Draft")),
              DropdownMenuItem(value: "Active", child: Text("Active")),
            ],
            onChanged: (v) => setState(() => status = v ?? "Draft"),
            decoration: const InputDecoration(labelText: "Status"),
          ),

          const SizedBox(height: 18),

          SizedBox(
            height: 46,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primaryPink),
              onPressed: _save,
              child: const Text("Save", style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}
