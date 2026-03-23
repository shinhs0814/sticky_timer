import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/timer_model.dart';
import 'add_new_timer_screen.dart';
import 'edit_group_screen.dart';
import 'timer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> categories = [];
  bool _isLoading = true;

  final List<CategoryModel> _defaultCategories = [
    CategoryModel(
      name: 'COOKING',
      timers: [
        TimerModel(
          name: '압력솥밥',
          stickerPath: 'assets/stickers/steamed_rice.png',
          durationSeconds: 30 * 60,
          category: 'COOKING',
        ),
        TimerModel(
          name: '된장찌개',
          stickerPath: 'assets/stickers/soup.png',
          durationSeconds: 25 * 60,
          category: 'COOKING',
        ),
        TimerModel(
          name: '냄비밥',
          stickerPath: 'assets/stickers/ricepot.png',
          durationSeconds: 20 * 60,
          category: 'COOKING',
        ),
      ],
    ),
    CategoryModel(
      name: 'EXERCISE',
      timers: [
        TimerModel(
          name: '조깅',
          stickerPath: 'assets/stickers/jogging.png',
          durationSeconds: 30 * 60,
          category: 'EXERCISE',
        ),
        TimerModel(
          name: '근력운동',
          stickerPath: 'assets/stickers/weight_cat.png',
          durationSeconds: 45 * 60,
          category: 'EXERCISE',
        ),
        TimerModel(
          name: '줄넘기',
          stickerPath: 'assets/stickers/jumprope_cat.png',
          durationSeconds: 15 * 60,
          category: 'EXERCISE',
        ),
      ],
    ),
    CategoryModel(
      name: 'LIFESTYLE',
      timers: [
        TimerModel(
          name: '독서',
          stickerPath: 'assets/stickers/book.png',
          durationSeconds: 60 * 60,
          category: 'LIFESTYLE',
        ),
        TimerModel(
          name: '양치',
          stickerPath: 'assets/stickers/tooth_brush.png',
          durationSeconds: 2 * 60,
          category: 'LIFESTYLE',
        ),
      ],
    ),
    CategoryModel(name: 'NO CATEGORY', timers: []),
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('categories');

    if (savedData != null) {
      final List<dynamic> jsonList = jsonDecode(savedData);
      setState(() {
        categories = jsonList.map((e) => CategoryModel.fromJson(e)).toList();
        _isLoading = false;
      });
    } else {
      setState(() {
        categories = _defaultCategories;
        _isLoading = false;
      });
    }
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonData = jsonEncode(
      categories.map((e) => e.toJson()).toList(),
    );
    await prefs.setString('categories', jsonData);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF7DD8C6),
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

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
                    child: const Text(
                      'MY STICKY TIMERS',
                      style: TextStyle(
                        fontFamily: 'Capriola',
                        color: Color(0xFF888888),
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditGroupScreen(
                            categories: categories,
                            onSave: (updated) {
                              setState(() => categories = updated);
                              _saveData();
                            },
                          ),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.settings,
                      color: Colors.grey.shade500,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),

            // 카테고리 + 스티커 목록
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: categories.map((category) {
                    if (category.timers.isEmpty) return const SizedBox.shrink();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              category.name,
                              style: const TextStyle(
                                fontFamily: 'Capriola',
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Divider(
                                color: Colors.white.withOpacity(0.6),
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 20,
                          runSpacing: 12,
                          children: category.timers.map((timer) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TimerScreen(timer: timer),
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    timer.stickerPath,
                                    width: 80,
                                    height: 80,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Icon(
                                        Icons.image,
                                        color: Colors.white,
                                        size: 36,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    timer.name,
                                    style: const TextStyle(
                                      fontFamily: 'Dongle',
                                      color: Colors.white,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),

            // + 버튼
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddNewTimerScreen(
                        categories: categories,
                        onSave: (newTimer) {
                          setState(() {
                            final cat = categories.firstWhere(
                              (c) => c.name == newTimer.category,
                              orElse: () {
                                final newCat = CategoryModel(
                                  name: newTimer.category,
                                  timers: [],
                                );
                                categories.add(newCat);
                                return newCat;
                              },
                            );
                            cat.timers.add(newTimer);
                          });
                          _saveData();
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.add, color: Colors.grey.shade600, size: 28),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
