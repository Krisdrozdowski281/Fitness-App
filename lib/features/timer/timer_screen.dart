import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/glass_card.dart';
import '../../shared/neon_text.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Repeating pulse animation for the massive timer
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    
    _scaleAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () {},
                  ),
                  const Text(
                    'TABATA: HIGH INTENSITY',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.auto_awesome, color: AppTheme.primaryNeonBlue),
                    onPressed: () {},
                  ),
                ],
              ),
              const Spacer(flex: 1),
              
              // Massive Digital Timer with Pulse Animation
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: const Center(
                      child: NeonText(
                        '00:45',
                        glowColor: AppTheme.primaryNeonBlue,
                        fontSize: 110,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  );
                },
              ),
              const Center(
                child: Text(
                  'WORK',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primaryNeonBlue,
                    letterSpacing: 4.0,
                  ),
                ),
              ),
              
              const Spacer(flex: 2),

              // Glassmorphic Workout Card (Current Exercise)
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeOutQuart,
                child: GlassCard(
                  borderColor: AppTheme.primaryNeonGreen.withOpacity(0.5),
                  child: Column(
                    children: [
                      const Text(
                        'CURRENT EXERCISE',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const NeonText(
                        'JUMP SQUATS',
                        glowColor: AppTheme.primaryNeonGreen,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.camera_front, color: AppTheme.primaryNeonGreen, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'AI Tracking Active',
                            style: TextStyle(
                              color: AppTheme.primaryNeonGreen.withOpacity(0.9),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Next Up indicator
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'NEXT: BURPEES',
                      style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '00:20',
                      style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              
              const Spacer(flex: 1),

              // Bottom Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white30, width: 2),
                    ),
                    child: IconButton(
                      iconSize: 32,
                      icon: const Icon(Icons.stop, color: Colors.white70),
                      onPressed: () {},
                    ),
                  ),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.primaryNeonBlue.withOpacity(0.2),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryNeonBlue.withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                      border: Border.all(color: AppTheme.primaryNeonBlue, width: 3),
                    ),
                    child: IconButton(
                      iconSize: 40,
                      icon: const Icon(Icons.pause, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white30, width: 2),
                    ),
                    child: IconButton(
                      iconSize: 32,
                      icon: const Icon(Icons.skip_next, color: Colors.white70),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
