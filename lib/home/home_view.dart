import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'home_controller.dart';
import '../agenda/agenda_view.dart';
import '../summary/summary_view.dart';
import '../profile/profile_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Allow body to expand behind the floating nav
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value,
            children: [
              const AgendaView()
                  .animate()
                  .fadeIn(duration: const Duration(milliseconds: 400))
                  .slideX(begin: 0.1, end: 0),
              const SummaryView()
                  .animate()
                  .fadeIn(duration: const Duration(milliseconds: 400))
                  .slideX(begin: 0.1, end: 0),
              const ProfileView()
                  .animate()
                  .fadeIn(duration: const Duration(milliseconds: 400))
                  .slideX(begin: 0.1, end: 0),
            ],
          )),
      bottomNavigationBar: _buildFloatingNavBar(context),
    );
  }

  Widget _buildFloatingNavBar(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      decoration: BoxDecoration(
        color: const Color(0x1AFFFFFF), // Glassy white with 10% opacity
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withAlpha(25),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(76),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.grid_view_rounded, 'Tasks'),
                _buildNavItem(1, Icons.auto_awesome_rounded, 'AI Insights'),
                _buildNavItem(2, Icons.person_rounded, 'Settings'),
              ],
            )),
      ),
    ).animate().slideY(
        begin: 1,
        end: 0,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutBack);
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = controller.currentIndex.value == index;
    final primaryBlue = const Color(0xFF3D8BFF);

    return InkWell(
      onTap: () => controller.changeTab(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color:
                  isSelected ? primaryBlue.withAlpha(51) : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isSelected ? primaryBlue : Colors.white54,
              size: 26,
            ),
          ),
          if (isSelected)
            Text(
              label,
              style: GoogleFonts.outfit(
                color: primaryBlue,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn().scale(),
        ],
      ),
    );
  }
}
