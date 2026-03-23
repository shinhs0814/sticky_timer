import 'package:flutter/material.dart';
import 'sticky_home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7DD8C6),
      body: Column(
        children: [
          const Spacer(),

          // 타이틀
          const SizedBox(
            width: double.infinity,
            child: Text(
              'STICKY TIMER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Capriola',
                color: Colors.white,
                fontSize: 36,
                letterSpacing: 3,
              ),
            ),
          ),

          const SizedBox(height: 32),

          // 시계 이미지
          Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Image.asset(
                'assets/splash_clock.png',
                width: 180,
                height: 180,
                errorBuilder: (_, __, ___) =>
                    const Text('⏰', style: TextStyle(fontSize: 100)),
              ),
            ),
          ),

          const Spacer(),

          // Made by Anna
          const Padding(
            padding: EdgeInsets.only(bottom: 32),
            child: Text(
              '© Made by Anna Shin 20260320',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Capriola',
                color: Colors.white60,
                fontSize: 12,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
