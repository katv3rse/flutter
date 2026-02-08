import 'package:flutter/material.dart';

class McqExamScreen extends StatefulWidget {
  final String title;
  final List<Map<String, dynamic>> questions;

  const McqExamScreen({
    super.key,
    required this.title,
    required this.questions,
  });

  @override
  State<McqExamScreen> createState() => _McqExamScreenState();
}

class _McqExamScreenState extends State<McqExamScreen> {
  int index = 0;
  int score = 0;

  /// stores selected option for EACH question
  late List<int?> selectedAnswers;

  bool submitted = false;

  @override
  void initState() {
    super.initState();
    selectedAnswers = List<int?>.filled(widget.questions.length, null);
  }

  void _next() {
    if (!submitted && selectedAnswers[index] == null) return;

    if (!submitted) {
      final correct = widget.questions[index]["answerIndex"] as int;
      if (selectedAnswers[index] == correct) score++;
    }

    if (index < widget.questions.length - 1) {
      setState(() => index++);
    } else if (!submitted) {
      // exam finished
      setState(() => submitted = true);

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Result"),
          content: Text("You scored $score / ${widget.questions.length}"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Review Answers"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Done"),
            ),
          ],
        ),
      );
    }
  }

  void _previous() {
    if (index > 0) {
      setState(() => index--);
    }
  }

  Color _optionColor(int optionIndex) {
    if (!submitted) {
      return selectedAnswers[index] == optionIndex
          ? const Color(0xFFFCE7F3)
          : Colors.white;
    }

    final correct = widget.questions[index]["answerIndex"] as int;

    if (optionIndex == correct) {
      return const Color(0xFFD1FAE5); // green
    }

    if (selectedAnswers[index] == optionIndex &&
        selectedAnswers[index] != correct) {
      return const Color(0xFFFEE2E2); // red
    }

    return Colors.white;
  }

  Color _borderColor(int optionIndex) {
    if (!submitted) {
      return selectedAnswers[index] == optionIndex
          ? const Color(0xFFEC4899)
          : Colors.grey.shade300;
    }

    final correct = widget.questions[index]["answerIndex"] as int;

    if (optionIndex == correct) {
      return const Color(0xFF10B981);
    }

    if (selectedAnswers[index] == optionIndex &&
        selectedAnswers[index] != correct) {
      return const Color(0xFFEF4444);
    }

    return Colors.grey.shade300;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(child: Text("No questions found")),
      );
    }

    final q = widget.questions[index];
    final options = (q["options"] as List).cast<String>();

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${index + 1} / ${widget.questions.length}",
              style: TextStyle(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              q["q"].toString(),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 14),

            // OPTIONS
            ...List.generate(options.length, (i) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _borderColor(i)),
                  color: _optionColor(i),
                ),
                child: RadioListTile<int>(
                  value: i,
                  groupValue: selectedAnswers[index],
                  onChanged: submitted
                      ? null
                      : (v) => setState(() => selectedAnswers[index] = v),
                  title: Text(
                    options[i],
                    style: TextStyle(
                      fontWeight: submitted &&
                          i == (q["answerIndex"] as int)
                          ? FontWeight.w800
                          : FontWeight.w600,
                    ),
                  ),
                  activeColor: const Color(0xFFEC4899),
                ),
              );
            }),

            const Spacer(),

            Row(
              children: [
                // PREVIOUS
                Expanded(
                  child: OutlinedButton(
                    onPressed: index > 0 ? _previous : null,
                    child: const Text("Previous"),
                  ),
                ),
                const SizedBox(width: 12),

                // NEXT / SUBMIT
                Expanded(
                  child: ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEC4899),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      index == widget.questions.length - 1 && !submitted
                          ? "Submit"
                          : "Next",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
