import 'package:flutter/material.dart';
import '../models/timer_model.dart';
import 'preset_timers_screen.dart';
import 'customize_screen.dart';

class AddNewTimerScreen extends StatelessWidget {
  final List<CategoryModel> categories;
  final Function(TimerModel) onSave;

  const AddNewTimerScreen({
    super.key,
    required this.categories,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7DD8C6),
      body: SafeArea(
        child: Column(
          children: [
            // 헤더
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    child: Text(
                      'MY STICKY TIMERS',
                      style: TextStyle(
                        fontFamily: 'Capriola',
                        color: Colors.grey.shade600,
                        fontSize: 22,
                      ),
                    ),
                  ),
                  Icon(Icons.settings, color: Colors.grey.shade500, size: 26),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // PRE-SET TIMER 카드
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PresetTimersScreen(
                        categories: categories,
                        onSave: onSave,
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/stickers/smiley.png',
                        width: 90,
                        height: 90,
                        errorBuilder: (_, __, ___) =>
                            const Text('🙂', style: TextStyle(fontSize: 60)),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'PRE-SET TIMER',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // CUSTOMIZE YOUR OWN 카드
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CustomizeScreen(
                        categories: categories,
                        onSave: onSave,
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/stickers/bath.png',
                        width: 90,
                        height: 90,
                        errorBuilder: (_, __, ___) =>
                            const Text('🛁', style: TextStyle(fontSize: 60)),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'CUSTOMIZE YOUR OWN',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
