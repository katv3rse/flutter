import 'package:flutter/material.dart';
import '../auth/login_view.dart';
import 'subject_details_screen.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
          (route) => false, // ✅ clears all previous pages
    );
  }

  @override
  Widget build(BuildContext context) {
    final subjects = <_SubjectCardData>[
      _SubjectCardData("English", "Grammar • Writing", Icons.menu_book_rounded, const Color(0xFF6D28D9)),
      _SubjectCardData("Nepali", "भाषा • व्याकरण", Icons.language_rounded, const Color(0xFFDC2626)),
      _SubjectCardData("Mathematics", "Algebra • Geometry", Icons.calculate_rounded, const Color(0xFF2563EB)),
      _SubjectCardData("Science", "Physics • Bio", Icons.science_rounded, const Color(0xFF059669)),
      _SubjectCardData("Social Studies", "Civics • History", Icons.public_rounded, const Color(0xFFF59E0B)),
      _SubjectCardData("Health, Population", "Wellness • Society", Icons.favorite_rounded, const Color(0xFFEC4899)),
      _SubjectCardData("Moral Education", "Values • Life", Icons.handshake_rounded, const Color(0xFF0EA5E9)),
      _SubjectCardData("Computer Science", "Basics • IT", Icons.computer_rounded, const Color(0xFF111827)),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        titleSpacing: 16,
        title: const Row(
          children: [
            _PinkDotIcon(),
            SizedBox(width: 10),
            Text(
              "Student Portal",
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: Color(0xFF111827),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _logout(context), // ✅ FIXED logout
            icon: const Icon(Icons.logout_rounded, color: Color(0xFF111827)),
            tooltip: "Logout",
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFCE7F3), Color(0xFFF3E8FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: const Color(0xFFFBCFE8)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back, Student 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111827),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Select a subject to view Exercises (PDF) or Exams (MCQ).",
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.25,
                      color: Color(0xFF374151),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              "Subjects",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, c) {
                // NOTE: you computed crossAxisCount but didn't use it before.
                // Keeping your UI unchanged: crossAxisCount is still fixed at 2 below.
                // If you WANT responsive 2/3 columns, tell me and I'll change it safely.
                final crossAxisCount = c.maxWidth >= 520 ? 3 : 2;

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: subjects.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // keeping same as your original UI
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.38,
                  ),
                  itemBuilder: (context, i) {
                    final s = subjects[i];
                    return _SubjectCard(
                      data: s,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SubjectDetailsScreen(subjectName: s.title),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= Models =================

class _SubjectCardData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;

  const _SubjectCardData(this.title, this.subtitle, this.icon, this.accent);
}

// ================= Subject Card =================

class _SubjectCard extends StatelessWidget {
  final _SubjectCardData data;
  final VoidCallback onTap;

  const _SubjectCard({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFEDE9FE)),
            boxShadow: const [
              BoxShadow(
                blurRadius: 14,
                offset: Offset(0, 8),
                color: Color(0x12000000),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: data.accent.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(data.icon, color: data.accent),
                  ),
                  const Spacer(),
                  const Icon(Icons.chevron_right_rounded, color: Color(0xFF9CA3AF)),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const Text(
                "Exercises • Exams",
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF374151),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= AppBar Icon =================

class _PinkDotIcon extends StatelessWidget {
  const _PinkDotIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFFCE7F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFBCFE8)),
      ),
      child: const Icon(Icons.school_rounded, size: 16, color: Color(0xFFBE185D)),
    );
  }
}
