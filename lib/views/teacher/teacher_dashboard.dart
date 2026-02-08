import 'package:flutter/material.dart';
import '../auth/login_view.dart';
import 'teacher_setup_screen.dart';
import 'questions_screen.dart'; // must contain TeacherQuestionsScreen

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  static const Color primaryPink = Color(0xFFEC4899);
  static const Color bg = Color(0xFFF7F7FB);
  static const Color borderPink = Color(0xFFF8C1D9);

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
          (route) => false,
    );
  }

  void _openSetup(BuildContext context, TeacherProgramType type) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TeacherSetupScreen(initialType: type)),
    );
  }

  void _openQuestions(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TeacherQuestionsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isPhone = width < 420;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        titleSpacing: 8,
        leading: IconButton(
          tooltip: "Back",
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF111827)),
        ),
        title: const Text(
          "Teacher Dashboard",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          // ✅ Prevent overflow: show compact logout on small screens
          if (isPhone)
            IconButton(
              tooltip: "Logout",
              onPressed: () => _logout(context),
              icon: const Icon(Icons.logout_rounded, color: primaryPink),
            )
          else
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: OutlinedButton.icon(
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout_rounded),
                label: const Text("Logout"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryPink,
                  side: const BorderSide(color: borderPink),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tabs (scrollable -> no overflow)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _TabChip("Dashboard", active: true, onTap: () {}),
                  _TabChip(
                    "Question Banks",
                    onTap: () => _openSetup(context, TeacherProgramType.questionBank),
                  ),
                  _TabChip(
                    "Exams",
                    onTap: () => _openSetup(context, TeacherProgramType.exam),
                  ),
                  _TabChip(
                    "Exercises",
                    onTap: () => _openSetup(context, TeacherProgramType.exercise),
                  ),
                  _TabChip(
                    "Questions",
                    onTap: () => _openQuestions(context),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 12),

            if (isPhone) ...[
              _ActionCard(
                title: "Create Question Bank",
                subtitle: "Choose subject & create bank",
                onPressed: () => _openSetup(context, TeacherProgramType.questionBank),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: "Create Exam",
                subtitle: "Choose subject & create exam",
                onPressed: () => _openSetup(context, TeacherProgramType.exam),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: "Create Exercise",
                subtitle: "Choose subject & create exercise",
                onPressed: () => _openSetup(context, TeacherProgramType.exercise),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: "Add Questions",
                subtitle: "Create MCQ or descriptive questions",
                onPressed: () => _openQuestions(context),
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    child: _ActionCard(
                      title: "Create Question Bank",
                      subtitle: "Choose subject & create bank",
                      onPressed: () => _openSetup(context, TeacherProgramType.questionBank),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActionCard(
                      title: "Create Exam",
                      subtitle: "Choose subject & create exam",
                      onPressed: () => _openSetup(context, TeacherProgramType.exam),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _ActionCard(
                      title: "Create Exercise",
                      subtitle: "Choose subject & create exercise",
                      onPressed: () => _openSetup(context, TeacherProgramType.exercise),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActionCard(
                      title: "Add Questions",
                      subtitle: "Create MCQ or descriptive questions",
                      onPressed: () => _openQuestions(context),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _TabChip(this.text, {required this.onTap, this.active = false});

  static const Color primaryPink = Color(0xFFEC4899);
  static const Color borderPink = Color(0xFFF8C1D9);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onPressed;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.onPressed,
  });

  static const Color primaryPink = Color(0xFFEC4899);
  static const Color borderPink = Color(0xFFF8C1D9);

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: onPressed,
              child: const Text("Get Started", style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}
