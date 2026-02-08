import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;
import 'package:open_filex/open_filex.dart';

class ExercisePdfScreen extends StatefulWidget {
  final String title;
  final String subject;
  final List<String> questions;

  const ExercisePdfScreen({
    super.key,
    required this.title,
    required this.subject,
    required this.questions,
  });

  @override
  State<ExercisePdfScreen> createState() => _ExercisePdfScreenState();
}

class _ExercisePdfScreenState extends State<ExercisePdfScreen> {
  bool _loading = true;
  String? _error;

  Future<pw.Font> _loadFont(String path) async {
    final data = await rootBundle.load(path);
    return pw.Font.ttf(data);
  }

  // ✅ Tries multiple font paths so it works with your current files
  Future<pw.ThemeData> _buildPdfTheme() async {
    // 1) If you have VARIABLE font (most likely from your screenshot)
    const variablePath =
        'assets/fonts/NotoSansDevanagari-Regular.ttf';

    // 2) If you later add regular/bold ttf files
    const regularPath = 'assets/fonts/NotoSansDevanagari-Regular.ttf';
    const boldPath = 'assets/fonts/NotoSansDevanagari-Bold.ttf';

    pw.Font base;
    pw.Font bold;

    try {
      base = await _loadFont(variablePath);
      bold = base; // variable font works for bold too
      return pw.ThemeData.withFont(base: base, bold: bold);
    } catch (_) {
      // ignore, try next
    }

    // Try regular + bold
    base = await _loadFont(regularPath);

    try {
      bold = await _loadFont(boldPath);
    } catch (_) {
      bold = base;
    }

    return pw.ThemeData.withFont(base: base, bold: bold);
  }

  @override
  void initState() {
    super.initState();
    _generateAndOpenPdf();
  }

  Future<void> _generateAndOpenPdf() async {
    try {
      final theme = await _buildPdfTheme();

      final doc = pw.Document();

      doc.addPage(
        pw.MultiPage(
          theme: theme,
          margin: const pw.EdgeInsets.all(24),
          build: (_) => [
            pw.Text(
              widget.title,
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Text(
              "Subject: ${widget.subject}",
              style: const pw.TextStyle(fontSize: 12),
            ),
            pw.SizedBox(height: 6),
            pw.Text(
              "Instructions: Answer all questions.",
              style: const pw.TextStyle(fontSize: 12),
            ),
            pw.Divider(),
            pw.SizedBox(height: 10),
            ...List.generate(widget.questions.length, (i) {
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 10),
                child: pw.Text(
                  "${i + 1}. ${widget.questions[i]}",
                  style: const pw.TextStyle(fontSize: 13),
                ),
              );
            }),
          ],
        ),
      );

      // ✅ Save in temp directory (no path_provider plugin needed)
      final safeName = widget.title.replaceAll(RegExp(r'[^a-zA-Z0-9]+'), "_");
      final file = File("${Directory.systemTemp.path}/$safeName.pdf");

      await file.writeAsBytes(await doc.save());

      await OpenFilex.open(file.path);

      if (!mounted) return;
      setState(() => _loading = false);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error =
        "Error: $e\n\n✅ Check:\n1) pubspec.yaml has:\n   assets:\n     - assets/fonts/\n2) Font file exists in assets/fonts/\n3) Run: flutter clean && flutter pub get && flutter run";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : (_error != null)
            ? Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Failed to open PDF\n\n$_error",
            textAlign: TextAlign.center,
          ),
        )
            : const Text("PDF opened successfully"),
      ),
    );
  }
}
