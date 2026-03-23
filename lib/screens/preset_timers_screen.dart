import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/timer_model.dart';
import 'customize_screen.dart';

class PresetTimersScreen extends StatelessWidget {
  final List<CategoryModel> categories;
  final Function(TimerModel) onSave;

  const PresetTimersScreen({
    super.key,
    required this.categories,
    required this.onSave,
  });

  final List<Map<String, dynamic>> presets = const [
    {
      'name': 'Rice Cooking',
      'sticker': 'assets/stickers/steamed_rice.png',
      'duration': 390,
    },
    {
      'name': 'Jogging',
      'sticker': 'assets/stickers/jogging.png',
      'duration': 1800,
    },
    {
      'name': 'Yoga',
      'sticker': 'assets/stickers/yogacat.png',
      'duration': 3600,
    },
    {
      'name': 'Gaming',
      'sticker': 'assets/stickers/controller.png',
      'duration': 7200,
    },
    {
      'name': 'Reading',
      'sticker': 'assets/stickers/book.png',
      'duration': 1800,
    },
    {
      'name': 'Bath time',
      'sticker': 'assets/stickers/bath.png',
      'duration': 1200,
    },
    {
      'name': 'Studying',
      'sticker': 'assets/stickers/todolist.png',
      'duration': 2700,
    },
    {'name': 'Music', 'sticker': 'assets/stickers/music.png', 'duration': 1800},
  ];

  String _formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) return '${h}Hour ${m}Min';
    if (s > 0) return '${m}Min ${s}Sec';
    return '${m}Min';
  }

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

            // 프리셋 목록
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: presets.length,
                        separatorBuilder: (_, __) =>
                            Divider(color: Colors.grey.shade200, height: 1),
                        itemBuilder: (context, index) {
                          final preset = presets[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            '${preset['name']} : ${_formatDuration(preset['duration'])}',
                                            style: TextStyle(
                                              color: Colors.grey.shade600,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      CustomizeScreen(
                                                        categories: categories,
                                                        onSave: onSave,
                                                        initialName:
                                                            preset['name'],
                                                        initialSticker:
                                                            preset['sticker'],
                                                        initialDuration:
                                                            preset['duration'],
                                                      ),
                                                ),
                                              );
                                            },
                                            child: Icon(
                                              Icons.edit,
                                              size: 16,
                                              color: Colors.grey.shade400,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      GestureDetector(
                                        onTap: () {
                                          final timer = TimerModel(
                                            name: preset['name'],
                                            stickerPath: preset['sticker'],
                                            durationSeconds: preset['duration'],
                                            category: 'NO CATEGORY',
                                          );
                                          onSave(timer);
                                          Navigator.of(
                                            context,
                                          ).popUntil((route) => route.isFirst);
                                        },
                                        child: Image.asset(
                                          preset['sticker'],
                                          width: 80,
                                          height: 80,
                                          errorBuilder: (_, __, ___) =>
                                              Container(
                                                width: 80,
                                                height: 80,
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade100,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: const Icon(
                                                  Icons.image,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    // Add Timer 버튼
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Add Timer',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
