import 'package:flutter/material.dart';
import '../models/timer_model.dart';
import 'select_sticker_screen.dart';
import 'set_timer_screen.dart';

class CustomizeScreen extends StatefulWidget {
  final List<CategoryModel> categories;
  final Function(TimerModel) onSave;
  final String? initialName;
  final String? initialSticker;
  final int? initialDuration;

  const CustomizeScreen({
    super.key,
    required this.categories,
    required this.onSave,
    this.initialName,
    this.initialSticker,
    this.initialDuration,
  });

  @override
  State<CustomizeScreen> createState() => _CustomizeScreenState();
}

class _CustomizeScreenState extends State<CustomizeScreen> {
  late TextEditingController _nameController;
  String? _selectedSticker;
  int? _selectedDuration;
  String? _selectedCategory;
  bool _categoryOpen = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _selectedSticker = widget.initialSticker;
    _selectedDuration = widget.initialDuration;
    _selectedCategory = widget.categories.isNotEmpty
        ? widget.categories.first.name
        : 'NO CATEGORY';
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String _formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) return '${h}HR ${m}MIN';
    if (s > 0) return '${m}MIN ${s}SEC';
    return '${m}MIN';
  }

  String _stickerName(String path) {
    return path.split('/').last.replaceAll('.png', '') + ' sticker.png';
  }

  void _save() {
    if (_nameController.text.isEmpty ||
        _selectedSticker == null ||
        _selectedDuration == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('모든 항목을 입력해주세요!', style: TextStyle(fontSize: 18)),
          backgroundColor: const Color(0xFF7DD8C6),
        ),
      );
      return;
    }

    final timer = TimerModel(
      name: _nameController.text,
      stickerPath: _selectedSticker!,
      durationSeconds: _selectedDuration!,
      category: _selectedCategory ?? 'NO CATEGORY',
    );
    widget.onSave(timer);
    Navigator.of(context).popUntil((route) => route.isFirst);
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

            // 카드
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 스티커 이름
                      Text(
                        'sticker name',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nameController,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade700,
                        ),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 스티커 선택
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SelectStickerScreen(
                                  initialSticker: _selectedSticker,
                                ),
                              ),
                            );
                            if (result != null) {
                              setState(() => _selectedSticker = result);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'select sticker',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      if (_selectedSticker != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          'sticker selected : ${_stickerName(_selectedSticker!)}',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // 타이머 설정
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SetTimerScreen(
                                  initialDuration: _selectedDuration,
                                ),
                              ),
                            );
                            if (result != null) {
                              setState(() => _selectedDuration = result);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'set timer',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      if (_selectedDuration != null) ...[
                        const SizedBox(height: 6),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'timer set : ${_formatDuration(_selectedDuration!)}',
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // 카테고리 선택
                      Text(
                        'select category',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () =>
                            setState(() => _categoryOpen = !_categoryOpen),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _selectedCategory ?? 'NO CATEGORY',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 18,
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
                      if (_categoryOpen)
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: widget.categories.map((cat) {
                              return Column(
                                children: [
                                  ListTile(
                                    title: Text(
                                      cat.name,
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 18,
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _selectedCategory = cat.name;
                                        _categoryOpen = false;
                                      });
                                    },
                                  ),
                                  if (cat != widget.categories.last)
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

                      // save 버튼
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _save,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'save',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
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
