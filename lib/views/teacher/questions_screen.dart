import 'package:flutter/material.dart';
import '../auth/login_view.dart';
import 'teacher_repo.dart';

class TeacherQuestionsScreen extends StatefulWidget {
  const TeacherQuestionsScreen({super.key});

  @override
  State<TeacherQuestionsScreen> createState() => _TeacherQuestionsScreenState();
}

class _TeacherQuestionsScreenState extends State<TeacherQuestionsScreen> {
  static const Color primaryPink = Color(0xFFEC4899);
  static const Color borderPink = Color(0xFFF8C1D9);
  static const Color bg = Color(0xFFF7F7FB);

  @override
  void initState() {
    super.initState();

    // Seed demo like your figma so page doesn't look empty
    if (TeacherRepo.questions.isEmpty) {
      TeacherRepo.questions.addAll([
        {
          "type": "MCQ",
          "status": "active",
          "difficulty": "Easy",
          "marks": 2,
          "question": "What is the value of x in the equation 2x + 5 = 15?",
          "hint": "Hint: Subtract 5 from both sides: 2x = 10, then divide by 2: x = 5",
          "options": ["5", "10", "7.5", "2.5"],
          "correctIndex": 0,
          "subject": "Mathematics",
          "className": "10th Grade",
          "belongsTo": "Algebra Basics",
          "belongsType": "Exercise",
        },
        {
          "type": "Descriptive",
          "status": "active",
          "difficulty": "Medium",
          "marks": 5,
          "question": "Explain Newton's First Law of Motion with an example.",
          "hint": "Hint: Should include: definition, real-world example, and application",
          "subject": "Science",
          "className": "10th Grade",
          "belongsTo": "Physics Basics",
          "belongsType": "Exercise",
        },
      ]);
    }
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
          (route) => false,
    );
  }

  Future<void> _addQuestion() async {
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _AddEditQuestionDialog(),
    );
    if (saved == true) setState(() {});
  }

  Future<void> _editQuestion(int index) async {
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _AddEditQuestionDialog(
        existing: TeacherRepo.questions[index],
        editIndex: index,
      ),
    );
    if (saved == true) setState(() {});
  }

  void _deleteQuestion(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete question?"),
        content: const Text("This cannot be undone."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() => TeacherRepo.questions.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final qs = TeacherRepo.questions;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        titleSpacing: 10,
        title: const Row(
          children: [
            Icon(Icons.menu_book_rounded, color: primaryPink),
            SizedBox(width: 8),
            Text(
              "Teacher Portal",
              style: TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        actions: [
          const Text(
            "Welcome, teacher",
            style: TextStyle(color: Color(0xFF111827), fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 10),
          OutlinedButton.icon(
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
            label: const Text("Logout"),
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryPink,
              side: const BorderSide(color: borderPink),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          // Tabs (scroll to avoid overflow)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _tab("Dashboard", active: false),
                  _tab("Question Banks", active: false),
                  _tab("Exercises", active: false),
                  _tab("Questions", active: true),
                ],
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 22),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Questions",
                            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF111827)),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Create and manage MCQ and Descriptive questions",
                            style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: _addQuestion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPink,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.add),
                        label: const Text("Add Question", style: TextStyle(fontWeight: FontWeight.w900)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                ...List.generate(qs.length, (i) {
                  return _QuestionCard(
                    data: qs[i],
                    onEdit: () => _editQuestion(i),
                    onDelete: () => _deleteQuestion(i),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(String text, {required bool active}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: active ? primaryPink : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: active ? primaryPink : borderPink),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: active ? Colors.white : const Color(0xFF111827),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.data,
    required this.onEdit,
    required this.onDelete,
  });

  final Map<String, dynamic> data;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  static const Color primaryPink = Color(0xFFEC4899);
  static const Color borderPink = Color(0xFFF8C1D9);

  @override
  Widget build(BuildContext context) {
    final type = (data["type"] ?? "MCQ").toString();
    final status = (data["status"] ?? "active").toString();
    final difficulty = (data["difficulty"] ?? "Easy").toString();
    final marks = (data["marks"] ?? 1).toString();
    final question = (data["question"] ?? "").toString();
    final hint = (data["hint"] ?? "").toString();

    final subject = (data["subject"] ?? "").toString();
    final className = (data["className"] ?? "").toString();
    final belongsTo = (data["belongsTo"] ?? "").toString();
    final belongsType = (data["belongsType"] ?? "").toString();

    final options = (data["options"] as List?)?.cast<String>() ?? const <String>[];
    final correctIndex = (data["correctIndex"] ?? 0) as int;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderPink),
        boxShadow: const [
          BoxShadow(blurRadius: 14, offset: Offset(0, 8), color: Color(0x12000000)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // chips + actions (like figma)
          Row(
            children: [
              _pill(type, filled: false),
              const SizedBox(width: 8),
              _pill(status, filled: true),
              const SizedBox(width: 8),
              _pill(difficulty, filled: false),
              const SizedBox(width: 8),
              Text("$marks marks", style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF374151))),
              const Spacer(),
              _iconBtn(Icons.edit_rounded, onEdit),
              const SizedBox(width: 8),
              _iconBtn(Icons.delete_rounded, onDelete, danger: true),
            ],
          ),
          const SizedBox(height: 12),

          Text(
            question,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF111827)),
          ),
          const SizedBox(height: 10),

          if (hint.isNotEmpty)
            Text(
              hint,
              style: const TextStyle(color: Color(0xFFBE185D), fontWeight: FontWeight.w700),
            ),

          const SizedBox(height: 14),

          if (type == "MCQ") ...[
            ...List.generate(options.length, (i) {
              final isCorrect = i == correctIndex;
              final letter = String.fromCharCode(65 + i); // A,B,C,D

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  color: isCorrect ? const Color(0xFFECFDF3) : const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isCorrect ? const Color(0xFF86EFAC) : const Color(0xFFE5E7EB)),
                ),
                child: Row(
                  children: [
                    Text("$letter. ", style: const TextStyle(fontWeight: FontWeight.w900)),
                    Expanded(child: Text(options[i], style: const TextStyle(fontWeight: FontWeight.w700))),
                    if (isCorrect)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: primaryPink,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          "Correct",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],

          const SizedBox(height: 10),
          const Divider(height: 22),

          Row(
            children: [
              Expanded(child: _meta("Subject", subject)),
              Expanded(child: _meta("Class", className)),
              Expanded(child: _meta("Belongs To", belongsTo)),
              Expanded(child: _meta("Type", belongsType)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _meta(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.w700)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: Color(0xFF111827), fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _pill(String text, {required bool filled}) {
    final bg = filled ? primaryPink : const Color(0xFFF3F4F6);
    final fg = filled ? Colors.white : const Color(0xFF111827);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: filled ? primaryPink : borderPink),
      ),
      child: Text(text, style: TextStyle(color: fg, fontWeight: FontWeight.w900, fontSize: 12)),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap, {bool danger = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: danger ? const Color(0xFFFCA5A5) : borderPink),
        ),
        child: Icon(icon, color: danger ? Colors.red : primaryPink, size: 20),
      ),
    );
  }
}

class _AddEditQuestionDialog extends StatefulWidget {
  const _AddEditQuestionDialog({this.existing, this.editIndex});

  final Map<String, dynamic>? existing;
  final int? editIndex;

  @override
  State<_AddEditQuestionDialog> createState() => _AddEditQuestionDialogState();
}

class _AddEditQuestionDialogState extends State<_AddEditQuestionDialog> {
  static const Color primaryPink = Color(0xFFEC4899);
  static const Color borderPink = Color(0xFFF8C1D9);
  static const Color lightPink = Color(0xFFFFF1F6);

  final _question = TextEditingController();
  final _hint = TextEditingController();
  final _belongsTo = TextEditingController();

  String type = "MCQ";
  String status = "active";
  String difficulty = "Easy";
  int marks = 2;

  String subject = "Mathematics";
  String className = "10th Grade";
  String belongsType = "Exercise";

  final _a = TextEditingController();
  final _b = TextEditingController();
  final _c = TextEditingController();
  final _d = TextEditingController();
  int correctIndex = 0;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;

    if (e != null) {
      type = (e["type"] ?? "MCQ").toString();
      status = (e["status"] ?? "active").toString();
      difficulty = (e["difficulty"] ?? "Easy").toString();
      marks = (e["marks"] ?? 2) as int;

      subject = (e["subject"] ?? subject).toString();
      className = (e["className"] ?? className).toString();
      belongsType = (e["belongsType"] ?? belongsType).toString();

      _question.text = (e["question"] ?? "").toString();
      _hint.text = (e["hint"] ?? "").toString();
      _belongsTo.text = (e["belongsTo"] ?? "").toString();

      final opts = (e["options"] as List?)?.cast<String>() ?? const <String>[];
      if (opts.length >= 4) {
        _a.text = opts[0];
        _b.text = opts[1];
        _c.text = opts[2];
        _d.text = opts[3];
      }
      correctIndex = (e["correctIndex"] ?? 0) as int;
    } else {
      _belongsTo.text = "Algebra Basics";
      _a.text = "5";
      _b.text = "10";
      _c.text = "7.5";
      _d.text = "2.5";
    }
  }

  @override
  void dispose() {
    _question.dispose();
    _hint.dispose();
    _belongsTo.dispose();
    _a.dispose();
    _b.dispose();
    _c.dispose();
    _d.dispose();
    super.dispose();
  }

  InputDecoration _dec(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: lightPink,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderPink),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryPink, width: 2),
      ),
    );
  }

  void _save() {
    if (_question.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter question")));
      return;
    }

    final map = <String, dynamic>{
      "type": type,
      "status": status,
      "difficulty": difficulty,
      "marks": marks,
      "question": _question.text.trim(),
      "hint": _hint.text.trim(),
      "subject": subject,
      "className": className,
      "belongsTo": _belongsTo.text.trim(),
      "belongsType": belongsType,
    };

    if (type == "MCQ") {
      map["options"] = [_a.text.trim(), _b.text.trim(), _c.text.trim(), _d.text.trim()];
      map["correctIndex"] = correctIndex;
    }

    if (widget.editIndex != null) {
      TeacherRepo.questions[widget.editIndex!] = map;
    } else {
      TeacherRepo.questions.insert(0, map);
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.existing == null ? "Add Question" : "Edit Question",
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context, false),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Fill details for the question. Active questions are visible in listings.",
                  style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: type,
                        items: const [
                          DropdownMenuItem(value: "MCQ", child: Text("MCQ")),
                          DropdownMenuItem(value: "Descriptive", child: Text("Descriptive")),
                        ],
                        onChanged: (v) => setState(() => type = v ?? "MCQ"),
                        decoration: _dec("Type"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: status,
                        items: const [
                          DropdownMenuItem(value: "active", child: Text("active")),
                          DropdownMenuItem(value: "draft", child: Text("draft")),
                        ],
                        onChanged: (v) => setState(() => status = v ?? "active"),
                        decoration: _dec("Status"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: difficulty,
                        items: const [
                          DropdownMenuItem(value: "Easy", child: Text("Easy")),
                          DropdownMenuItem(value: "Medium", child: Text("Medium")),
                          DropdownMenuItem(value: "Hard", child: Text("Hard")),
                        ],
                        onChanged: (v) => setState(() => difficulty = v ?? "Easy"),
                        decoration: _dec("Difficulty"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        value: marks,
                        items: const [
                          DropdownMenuItem(value: 1, child: Text("1")),
                          DropdownMenuItem(value: 2, child: Text("2")),
                          DropdownMenuItem(value: 5, child: Text("5")),
                          DropdownMenuItem(value: 10, child: Text("10")),
                        ],
                        onChanged: (v) => setState(() => marks = v ?? 2),
                        decoration: _dec("Marks"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                const Text("Question", style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                TextField(controller: _question, maxLines: 2, decoration: _dec("Write your question...")),

                const SizedBox(height: 12),
                const Text("Hint", style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                TextField(controller: _hint, maxLines: 2, decoration: _dec("Optional hint...")),

                const SizedBox(height: 12),

                if (type == "MCQ") ...[
                  const Text("Options", style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  _optionRow("A", _a, 0),
                  const SizedBox(height: 10),
                  _optionRow("B", _b, 1),
                  const SizedBox(height: 10),
                  _optionRow("C", _c, 2),
                  const SizedBox(height: 10),
                  _optionRow("D", _d, 3),
                  const SizedBox(height: 12),
                ],

                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: subject,
                        items: const [
                          DropdownMenuItem(value: "Mathematics", child: Text("Mathematics")),
                          DropdownMenuItem(value: "Science", child: Text("Science")),
                          DropdownMenuItem(value: "English", child: Text("English")),
                          DropdownMenuItem(value: "Nepali", child: Text("Nepali")),
                        ],
                        onChanged: (v) => setState(() => subject = v ?? subject),
                        decoration: _dec("Subject"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: className,
                        items: const [
                          DropdownMenuItem(value: "10th Grade", child: Text("10th Grade")),
                          DropdownMenuItem(value: "11th Grade", child: Text("11th Grade")),
                          DropdownMenuItem(value: "12th Grade", child: Text("12th Grade")),
                        ],
                        onChanged: (v) => setState(() => className = v ?? className),
                        decoration: _dec("Class"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(controller: _belongsTo, decoration: _dec("Belongs To (e.g., Algebra Basics)")),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: belongsType,
                        items: const [
                          DropdownMenuItem(value: "Exercise", child: Text("Exercise")),
                          DropdownMenuItem(value: "Exam", child: Text("Exam")),
                          DropdownMenuItem(value: "Question Bank", child: Text("Question Bank")),
                        ],
                        onChanged: (v) => setState(() => belongsType = v ?? belongsType),
                        decoration: _dec("Type"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel", style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPink,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("Save", style: TextStyle(fontWeight: FontWeight.w900)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _optionRow(String label, TextEditingController c, int idx) {
    final selected = correctIndex == idx;

    return Container(
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFECFDF3) : lightPink,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? const Color(0xFF86EFAC) : borderPink),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Text("$label.", style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: c,
              decoration: const InputDecoration(border: InputBorder.none, hintText: "Option"),
            ),
          ),
          const SizedBox(width: 10),
          ChoiceChip(
            selected: selected,
            label: const Text("Correct"),
            selectedColor: primaryPink,
            labelStyle: TextStyle(
              color: selected ? Colors.white : const Color(0xFF111827),
              fontWeight: FontWeight.w900,
            ),
            onSelected: (_) => setState(() => correctIndex = idx),
          ),
        ],
      ),
    );
  }
}
