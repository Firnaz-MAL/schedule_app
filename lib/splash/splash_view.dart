import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // Start initialization when the view is built
    controller.onInit();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Color(0xFF1A1F2C),
              Color(0xFF0F1219),
            ],
            center: Alignment.center,
            radius: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Glowing Futuristic Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3D8BFF).withAlpha(76),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_awesome,
                size: 80,
                color: Color(0xFF3D8BFF),
              )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(
                      duration: const Duration(seconds: 2),
                      color: Colors.white24)
                  .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.1, 1.1),
                    duration: const Duration(seconds: 2),
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .scale(
                    begin: const Offset(1.1, 1.1),
                    end: const Offset(1, 1),
                    duration: const Duration(seconds: 2),
                    curve: Curves.easeInOut,
                  ),
            ),
            const SizedBox(height: 40),
            // Title with Orbitron
            Text(
              'SCHEDULE AI',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                letterSpacing: 4,
                fontSize: 32,
                shadows: [
                  const Shadow(
                    color: Color(0xFF3D8BFF),
                    blurRadius: 15,
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: const Duration(seconds: 1))
                .slideY(begin: 0.5, end: 0),
            const SizedBox(height: 10),
            Text(
              'FUTURE OF PRODUCTIVITY',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white54,
                    letterSpacing: 2,
                  ),
            ).animate().fadeIn(
                delay: const Duration(milliseconds: 500),
                duration: const Duration(seconds: 1)),
            const SizedBox(height: 80),
            const CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF3D8BFF)),
            ).animate().fadeIn(delay: const Duration(seconds: 1)),
          ],
        ),
      ),
    );
  }
}
