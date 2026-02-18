import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('SYSTEM CONFIG'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
        children: [
          _buildProfileHeader(context),
          const SizedBox(height: 32),
          _buildSectionTitle('CORE INTERFACE'),
          const SizedBox(height: 12),
          _buildGlassTile(
            title: 'DARK EMISSION',
            subtitle: 'FORCED TERMINAL AESTHETIC',
            trailing: Obx(() => Switch(
                  value: controller.isDarkMode.value,
                  onChanged: (v) => controller.toggleTheme(),
                )),
            icon: Icons.brightness_4_rounded,
          ),
          const SizedBox(height: 24),
          _buildSectionTitle('SYSTEM INFO'),
          const SizedBox(height: 12),
          _buildGlassTile(
            title: 'FIRMWARE VERSION',
            subtitle: 'BUILD 1.0.0-STABLE',
            trailing:
                const Text('1.0.0', style: TextStyle(color: Colors.white54)),
            icon: Icons.info_outline_rounded,
          ),
          const SizedBox(height: 16),
          _buildGlassTile(
            title: 'NEURAL LINK',
            subtitle: 'CONNECTED TO GEMINI-PRO',
            trailing:
                const Icon(Icons.check_circle_outline, color: Colors.green),
            icon: Icons.hub_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF3D8BFF), Color(0xFF8A4BFF)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3D8BFF).withAlpha(76),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFF0F1219),
            child: Icon(Icons.person_rounded, size: 50, color: Colors.white70),
          ),
        ).animate().scale(delay: const Duration(milliseconds: 200)).fadeIn(),
        const SizedBox(height: 16),
        Text(
          'OPERATOR',
          style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
              color: Colors.white),
        ).animate().fadeIn(delay: const Duration(milliseconds: 400)),
        Text(
          'LEVEL 1 ACCESS CODE',
          style: GoogleFonts.outfit(
              fontSize: 12, color: Colors.white38, letterSpacing: 2),
        ).animate().fadeIn(delay: const Duration(milliseconds: 600)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.orbitron(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
          color: const Color(0xFF3D8BFF)),
    ).animate().fadeIn();
  }

  Widget _buildGlassTile(
      {required String title,
      required String subtitle,
      required Widget trailing,
      required IconData icon}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x1AFFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(12)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF3D8BFF).withAlpha(25),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF3D8BFF), size: 22),
        ),
        title: Text(title,
            style: GoogleFonts.orbitron(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        subtitle: Text(subtitle,
            style: GoogleFonts.outfit(fontSize: 10, color: Colors.white38)),
        trailing: trailing,
      ),
    ).animate().fadeIn().slideX(begin: 0.1, end: 0);
  }
}
