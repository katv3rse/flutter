class User {
  final String email;
  final String password;
  final String role; // 'Teacher' or 'Student'

  User({
    required this.email,
    required this.password,
    required this.role,
  });
}
