import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/timer_model.dart';

class EditGroup2Screen extends StatefulWidget {
  final CategoryModel category;
  final List<CategoryModel> allCategories;
  final Function(CategoryModel) onSave;

  const EditGroup2Screen({
    super.key,
    required this.category,
    required this.allCategories,
    required this.onSave,
  });

  @override
  State<EditGroup2Screen> createState() => _EditGroup2ScreenState();
}

class _EditGroup2ScreenState extends State<EditGroup2Screen> {
  late List<TimerModel> _timers;
  bool _addStickerOpen = false;

  List<TimerModel> get _allSavedTimers {
    return widget.allCategories
        .expand((cat) => cat.timers)
        .where((t) => !_timers.any((existing) => existing.name == t.name))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _timers = List.from(widget.category.timers);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7DD8C6),
      body: SafeArea(
        child: Column(
          children: [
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
                      style: GoogleFonts.pacifico(
                        color: Colors.grey.shade600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Icon(Icons.settings, color: Colors.grey.shade500, size: 26),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Select Category to Edit',
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.category.name,
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_down,
                              color: const Color(0xFF7DD8C6),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Your Current Stickers',
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _timers.isEmpty
                          ? Text(
                              '스티커가 없어요!',
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade400,
                                fontSize: 14,
                              ),
                            )
                          : Wrap(
                              spacing: 20,
                              runSpacing: 12,
                              children: _timers.map((timer) {
                                return Column(
                                  children: [
                                    Image.asset(
                                      timer.stickerPath,
                                      width: 70,
                                      height: 70,
                                      errorBuilder: (_, __, ___) => Container(
                                        width: 70,
                                        height: 70,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.image,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          timer.name,
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey.shade500,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        GestureDetector(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (_) => AlertDialog(
                                                title: const Text(
                                                  '스티커 삭제',
                                                  style: TextStyle(
                                                    fontFamily: 'Capriola',
                                                  ),
                                                ),
                                                content: Text(
                                                  '${timer.name} 을 삭제할까요?',
                                                  style: const TextStyle(
                                                    fontFamily: 'Dongle',
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(context),
                                                    child: const Text(
                                                      '취소',
                                                      style: TextStyle(
                                                        fontFamily: 'Dongle',
                                                        fontSize: 18,
                                                        color: Color(
                                                          0xFF7DD8C6,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TextButton(
                                                    onPressed: () {
                                                      setState(
                                                        () => _timers.remove(
                                                          timer,
                                                        ),
                                                      );
                                                      Navigator.pop(context);
                                                    },
                                                    child: const Text(
                                                      '삭제',
                                                      style: TextStyle(
                                                        fontFamily: 'Dongle',
                                                        fontSize: 18,
                                                        color: Colors.redAccent,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                          child: const Icon(
                                            Icons.delete,
                                            size: 18,
                                            color: Colors.redAccent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                      const SizedBox(height: 20),
                      Text(
                        'Add New Sticker',
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () =>
                            setState(() => _addStickerOpen = !_addStickerOpen),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '타이머 선택...',
                                style: GoogleFonts.poppins(
                                  color: Colors.grey.shade400,
                                  fontSize: 14,
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: const Color(0xFF7DD8C6),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_addStickerOpen)
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: _allSavedTimers.isEmpty
                              ? Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(
                                    '추가할 수 있는 타이머가 없어요!',
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey.shade400,
                                      fontSize: 14,
                                    ),
                                  ),
                                )
                              : Column(
                                  children: _allSavedTimers.map((timer) {
                                    return Column(
                                      children: [
                                        ListTile(
                                          leading: Image.asset(
                                            timer.stickerPath,
                                            width: 36,
                                            height: 36,
                                            errorBuilder: (_, __, ___) =>
                                                const Icon(
                                                  Icons.image,
                                                  color: Colors.grey,
                                                ),
                                          ),
                                          title: Text(
                                            timer.name,
                                            style: GoogleFonts.poppins(
                                              color: Colors.grey.shade600,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _timers.add(
                                                TimerModel(
                                                  name: timer.name,
                                                  stickerPath:
                                                      timer.stickerPath,
                                                  durationSeconds:
                                                      timer.durationSeconds,
                                                  category:
                                                      widget.category.name,
                                                ),
                                              );
                                              _addStickerOpen = false;
                                            });
                                          },
                                        ),
                                        if (timer != _allSavedTimers.last)
                                          Divider(
                                            color: Colors.grey.shade200,
                                            height: 1,
                                          ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                        ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            final updatedCategory = CategoryModel(
                              name: widget.category.name,
                              timers: _timers,
                            );
                            widget.onSave(updatedCategory);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Save',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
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
