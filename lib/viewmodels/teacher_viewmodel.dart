import 'package:flutter/material.dart';

class Exercise {
  final String title;
  final String subject;

  Exercise({required this.title, required this.subject});
}

class TeacherViewModel extends ChangeNotifier {
  final List<String> subjects = [
    'Math',
    'Science',
    'Social',
    'English',
    'Health & Population'
  ];

  // Dummy exercises for grade 5
  final List<Exercise> exercises = [
    Exercise(title: 'Addition Practice', subject: 'Math'),
    Exercise(title: 'Plant Life Cycle', subject: 'Science'),
    Exercise(title: 'Nepal History', subject: 'Social'),
    Exercise(title: 'Reading Comprehension', subject: 'English'),
    Exercise(title: 'Healthy Habits', subject: 'Health & Population'),
  ];

  // Get exercises by subject
  List<Exercise> getExercisesBySubject(String subject) {
    return exercises.where((e) => e.subject == subject).toList();
  }
}
