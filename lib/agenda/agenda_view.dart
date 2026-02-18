import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'agenda_controller.dart';

class AgendaView extends GetView<AgendaController> {
  const AgendaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Background is handled by HomeView
      appBar: AppBar(
        title: const Text('TASK MODULE'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.agendas.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inventory_2_outlined,
                    size: 64, color: Colors.white24),
                const SizedBox(height: 16),
                Text(
                  'NO ACTIVE MISSIONS',
                  style: GoogleFonts.orbitron(
                      color: Colors.white24, letterSpacing: 2),
                ),
              ],
            ).animate().fadeIn().scale(),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: controller.agendas.length,
          itemBuilder: (context, index) {
            final agenda = controller.agendas[index];
            final date = DateTime.parse(agenda['dateTime']);
            return _buildGlassCard(context, agenda, date, index);
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAgenda(context),
        backgroundColor: const Color(0xFF3D8BFF),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
      ).animate(onPlay: (c) => c.repeat()).shimmer(
          delay: const Duration(seconds: 3),
          duration: const Duration(seconds: 1)),
    );
  }

  Widget _buildGlassCard(BuildContext context, Map<String, dynamic> agenda,
      DateTime date, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0x1AFFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(12)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF3D8BFF).withAlpha(12),
                Colors.transparent,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF3D8BFF).withAlpha(25),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.bolt_rounded, color: Color(0xFF3D8BFF)),
            ),
            title: Text(
              agenda['title'].toUpperCase(),
              style: GoogleFonts.orbitron(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: Colors.white.withAlpha(229),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_rounded,
                      size: 12, color: Colors.white38),
                  const SizedBox(width: 4),
                  Text(
                    DateFormat('dd MMMM yyyy').format(date).toUpperCase(),
                    style: GoogleFonts.outfit(
                        fontSize: 11,
                        color: Colors.white38,
                        letterSpacing: 0.5),
                  ),
                ],
              ),
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete_outline_rounded,
                  color: Colors.red.withAlpha(178)),
              onPressed: () => controller.deleteAgenda(agenda['id']),
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: index * 100))
        .slideX(begin: 0.2, end: 0);
  }

  void _showAddAgenda(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: Colors.white.withAlpha(25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'INITIALIZE NEW TASK',
              style: GoogleFonts.orbitron(
                  color: const Color(0xFF3D8BFF),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: controller.titleController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'TASK DESCRIPTION',
                labelStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: Colors.white.withAlpha(12),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.edit_note_rounded,
                    color: Color(0xFF3D8BFF)),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                controller.saveAgenda();
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(60),
                backgroundColor: const Color(0xFF3D8BFF),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
              child: Text('COMMENCE MISSION',
                  style: GoogleFonts.orbitron(
                      fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
