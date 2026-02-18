import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'summary_controller.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SummaryView extends GetView<SummaryController> {
  const SummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('AI COGNITION'),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildAIStatusHeader(context),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF3D8BFF)),
                    ).animate().fadeIn(),
                  );
                }
                if (controller.summary.value.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.psychology_outlined,
                            size: 64, color: Colors.white24),
                        const SizedBox(height: 16),
                        Text(
                          'AWAITING INPUT...',
                          style: GoogleFonts.orbitron(
                              color: Colors.white24, letterSpacing: 2),
                        ),
                      ],
                    ).animate().fadeIn().scale(),
                  );
                }
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0x1AFFFFFF),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withAlpha(12)),
                  ),
                  child: SingleChildScrollView(
                    child: MarkdownBody(
                      data: controller.summary.value,
                      styleSheet: MarkdownStyleSheet(
                        p: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 14, height: 1.6),
                        h1: GoogleFonts.orbitron(
                            color: const Color(0xFF3D8BFF),
                            fontWeight: FontWeight.bold),
                        h2: GoogleFonts.orbitron(
                            color: const Color(0xFF8A4BFF),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(duration: const Duration(milliseconds: 600))
                    .slideY(begin: 0.1, end: 0);
              }),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: controller.generateSummary,
              icon: const Icon(Icons.auto_awesome),
              label: Text('GENERATE COGNITION',
                  style: GoogleFonts.orbitron(
                      fontWeight: FontWeight.bold, letterSpacing: 1)),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(60),
                backgroundColor: const Color(0xFF3D8BFF),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ).animate().fadeIn(delay: const Duration(milliseconds: 400)),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildAIStatusHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0x0DFFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(12)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF3D8BFF).withAlpha(51),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.auto_awesome,
                    color: Color(0xFF3D8BFF), size: 20)
                .animate(onPlay: (c) => c.repeat())
                .shimmer(duration: const Duration(seconds: 2)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NEURAL SUMMARY',
                style: GoogleFonts.orbitron(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    color: Colors.white),
              ),
              Text(
                'ANALYZING TEMPORAL DATA',
                style: GoogleFonts.outfit(
                    fontSize: 10, color: Colors.white38, letterSpacing: 1),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: -0.1, end: 0);
  }
}
