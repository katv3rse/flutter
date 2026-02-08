import 'dart:async';
import 'package:flutter/material.dart';
import '../../viewmodels/student_viewmodel.dart';

class ExamAttemptPage extends StatefulWidget {
  final Exam exam;

  const ExamAttemptPage({super.key, required this.exam});

  @override
  State<ExamAttemptPage> createState() => _ExamAttemptPageState();
}

class _ExamAttemptPageState extends State<ExamAttemptPage> {
  late Timer _timer;
  int _remainingSeconds = 0;

  int _currentIndex = 0;
  late List<int?> _selectedAnswers;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.exam.duration * 60;
    _selectedAnswers = List.filled(widget.exam.questions.length, null);
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        _timer.cancel();
        _submitExam();
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _nextQuestion() {
    if (_selectedAnswers[_currentIndex] != null && _currentIndex < widget.exam.questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    }
  }

  void _previousQuestion() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  void _submitExam() {
    _timer.cancel();
    setState(() {
      _submitted = true;
    });
    int score = 0;
    for (int i = 0; i < widget.exam.questions.length; i++) {
      if (_selectedAnswers[i] == widget.exam.questions[i].correctIndex) {
        score++;
      }
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Exam Finished'),
        content: Text('You scored $score out of ${widget.exam.questions.length}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final min = (seconds ~/ 60).toString().padLeft(2, '0');
    final sec = (seconds % 60).toString().padLeft(2, '0');
    return '$min:$sec';
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.exam.questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.exam.title),
        actions: [
          Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Text(
                  _formatTime(_remainingSeconds),
                  style: const TextStyle(fontSize: 18),
                ),
              )),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _submitted
            ? ListView.builder(
          itemCount: widget.exam.questions.length,
          itemBuilder: (context, index) {
            final q = widget.exam.questions[index];
            return Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Q${index + 1}: ${q.questionText}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(q.options.length, (i) {
                        Color color = Colors.black;
                        if (i == q.correctIndex) {
                          color = Colors.green; // correct answer
                        } else if (_selectedAnswers[index] == i &&
                            i != q.correctIndex) {
                          color = Colors.red; // wrong selection
                        }
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text(
                            '• ${q.options[i]}',
                            style: TextStyle(color: color),
                          ),
                        );
                      }),
                    ]),
              ),
            );
          },
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${widget.exam.questions.length}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question.questionText,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(question.options.length, (i) {
                      return RadioListTile<int>(
                        title: Text(question.options[i]),
                        value: i,
                        groupValue: _selectedAnswers[_currentIndex],
                        onChanged: (val) {
                          setState(() {
                            _selectedAnswers[_currentIndex] = val;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentIndex > 0)
                  ElevatedButton(
                    onPressed: _previousQuestion,
                    child: const Text('Previous'),
                  ),
                ElevatedButton(
                  onPressed: _selectedAnswers[_currentIndex] == null
                      ? null
                      : (_currentIndex == widget.exam.questions.length - 1
                      ? _submitExam
                      : _nextQuestion),
                  child: Text(_currentIndex ==
                      widget.exam.questions.length - 1
                      ? 'Submit'
                      : 'Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
