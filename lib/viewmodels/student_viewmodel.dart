import 'package:flutter/material.dart';

class StudentViewModel extends ChangeNotifier {
  // Dummy login data
  final Map<String, Map<String, String>> _users = {
    'teacher@test.com': {'password': '12345678', 'role': 'teacher'},
    'student@test.com': {'password': '12345678', 'role': 'student'},
  };

  String? _loggedInUser;
  String? _role;

  // Grade 5 subjects
  final List<String> subjects = [
    'Math',
    'Science',
    'Social',
    'English',
    'Health & Population',
  ];

  // Dummy question bank
  final Map<String, List<Question>> questionBank = {
    'Math': [
      Question(
          questionText: '2 + 2 = ?',
          options: ['2', '3', '4', '5'],
          correctIndex: 2),
      Question(
          questionText: '5 x 3 = ?',
          options: ['8', '15', '10', '20'],
          correctIndex: 1),
      Question(
          questionText: '10 ÷ 2 = ?',
          options: ['2', '5', '10', '20'],
          correctIndex: 1),
      Question(
          questionText: 'Square of 4?',
          options: ['8', '12', '16', '20'],
          correctIndex: 2),
      Question(
          questionText: '3 + 6 = ?',
          options: ['8', '9', '7', '6'],
          correctIndex: 1),
    ],
    'Science': [
      Question(
          questionText: 'Water boils at?',
          options: ['90°C', '100°C', '120°C', '80°C'],
          correctIndex: 1),
      Question(
          questionText: 'Sun is a?',
          options: ['Planet', 'Star', 'Moon', 'Comet'],
          correctIndex: 1),
    ],
    'Social': [
      Question(
          questionText: 'Capital of France?',
          options: ['Paris', 'London', 'Berlin', 'Rome'],
          correctIndex: 0),
    ],
    'English': [
      Question(
          questionText: 'Opposite of "Hot"?',
          options: ['Cold', 'Warm', 'Cool', 'Fire'],
          correctIndex: 0),
    ],
    'Health & Population': [
      Question(
          questionText: 'Which vitamin is in sunlight?',
          options: ['Vitamin A', 'Vitamin B', 'Vitamin C', 'Vitamin D'],
          correctIndex: 3),
    ],
  };

  // Dummy exams for each subject
  final Map<String, List<Exam>> exams = {
    'Math': [
      Exam(
        title: 'Math Test',
        duration: 30,
        questions: [
          Question(
              questionText: '2 + 2 = ?',
              options: ['2', '3', '4', '5'],
              correctIndex: 2),
          Question(
              questionText: '5 x 3 = ?',
              options: ['8', '15', '10', '20'],
              correctIndex: 1),
          Question(
              questionText: '10 ÷ 2 = ?',
              options: ['2', '5', '10', '20'],
              correctIndex: 1),
          Question(
              questionText: 'Square of 4?',
              options: ['8', '12', '16', '20'],
              correctIndex: 2),
          Question(
              questionText: '3 + 6 = ?',
              options: ['8', '9', '7', '6'],
              correctIndex: 1),
          Question(
              questionText: '7 x 2 = ?',
              options: ['14', '12', '10', '16'],
              correctIndex: 0),
          Question(
              questionText: '15 ÷ 3 = ?',
              options: ['5', '4', '6', '3'],
              correctIndex: 0),
          Question(
              questionText: '5² = ?',
              options: ['10', '25', '20', '15'],
              correctIndex: 1),
          Question(
              questionText: '9 - 4 = ?',
              options: ['5', '6', '4', '3'],
              correctIndex: 0),
          Question(
              questionText: '12 + 8 = ?',
              options: ['18', '20', '22', '21'],
              correctIndex: 1),
        ],
      ),
    ],
    'Science': [
      Exam(
        title: 'Science Test',
        duration: 30,
        questions: [
          Question(
              questionText: 'Water boils at?',
              options: ['90°C', '100°C', '120°C', '80°C'],
              correctIndex: 1),
          Question(
              questionText: 'Sun is a?',
              options: ['Planet', 'Star', 'Moon', 'Comet'],
              correctIndex: 1),
        ],
      ),
    ],
    'Social': [
      Exam(
        title: 'Social Test',
        duration: 30,
        questions: [
          Question(
              questionText: 'Capital of France?',
              options: ['Paris', 'London', 'Berlin', 'Rome'],
              correctIndex: 0),
        ],
      ),
    ],
    'English': [
      Exam(
        title: 'English Test',
        duration: 30,
        questions: [
          Question(
              questionText: 'Opposite of "Hot"?',
              options: ['Cold', 'Warm', 'Cool', 'Fire'],
              correctIndex: 0),
        ],
      ),
    ],
    'Health & Population': [
      Exam(
        title: 'Health Test',
        duration: 30,
        questions: [
          Question(
              questionText: 'Which vitamin is in sunlight?',
              options: ['Vitamin A', 'Vitamin B', 'Vitamin C', 'Vitamin D'],
              correctIndex: 3),
        ],
      ),
    ],
  };

  // Dummy exercises (like question bank but separate)
  final Map<String, List<Question>> exercises = {
    'Math': [
      Question(
          questionText: '1 + 1 = ?',
          options: ['1', '2', '3', '4'],
          correctIndex: 1),
    ],
    'Science': [
      Question(
          questionText: 'Air is made of?',
          options: ['Oxygen', 'Nitrogen', 'Both', 'Carbon'],
          correctIndex: 2),
    ],
  };

  // Login function
  bool login(String email, String password) {
    if (_users.containsKey(email) && _users[email]!['password'] == password) {
      _loggedInUser = email;
      _role = _users[email]!['role'];
      notifyListeners();
      return true;
    }
    return false;
  }

  String? get role => _role;
  String? get loggedInUser => _loggedInUser;

  // Get exams by subject
  List<Exam> getExamsBySubject(String subject) {
    return exams[subject] ?? [];
  }

  // Get question bank by subject
  List<Question> getQuestionBankBySubject(String subject) {
    return questionBank[subject] ?? [];
  }

  // Get exercises by subject
  List<Question> getExercisesBySubject(String subject) {
    return exercises[subject] ?? [];
  }
}

// Model Classes
class Question {
  final String questionText;
  final List<String> options;
  final int correctIndex;

  Question({
    required this.questionText,
    required this.options,
    required this.correctIndex,
  });
}

class Exam {
  final String title;
  final int duration; // in minutes
  final List<Question> questions;

  Exam({
    required this.title,
    required this.duration,
    required this.questions,
  });
}
