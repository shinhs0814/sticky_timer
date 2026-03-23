import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SetTimerScreen extends StatefulWidget {
  final int? initialDuration;

  const SetTimerScreen({super.key, this.initialDuration});

  @override
  State<SetTimerScreen> createState() => _SetTimerScreenState();
}

class _SetTimerScreenState extends State<SetTimerScreen> {
  late FixedExtentScrollController _hrController;
  late FixedExtentScrollController _minController;
  late FixedExtentScrollController _secController;

  int _selectedHr = 0;
  int _selectedMin = 1;
  int _selectedSec = 0;

  final List<int> _quickPresets = [5, 15, 30];

  @override
  void initState() {
    super.initState();
    if (widget.initialDuration != null) {
      _selectedHr = widget.initialDuration! ~/ 3600;
      _selectedMin = (widget.initialDuration! % 3600) ~/ 60;
      _selectedSec = widget.initialDuration! % 60;
    }
    _hrController = FixedExtentScrollController(initialItem: _selectedHr);
    _minController = FixedExtentScrollController(initialItem: _selectedMin);
    _secController = FixedExtentScrollController(initialItem: _selectedSec);
  }

  @override
  void dispose() {
    _hrController.dispose();
    _minController.dispose();
    _secController.dispose();
    super.dispose();
  }

  int get _totalSeconds =>
      _selectedHr * 3600 + _selectedMin * 60 + _selectedSec;

  void _applyPreset(int minutes) {
    setState(() {
      _selectedHr = 0;
      _selectedMin = minutes;
      _selectedSec = 0;
    });
    _hrController.animateToItem(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
    _minController.animateToItem(
      minutes,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
    _secController.animateToItem(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Widget _buildPicker({
    required String label,
    required int count,
    required FixedExtentScrollController controller,
    required int selectedValue,
    required Function(int) onChanged,
  }) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListWheelScrollView.useDelegate(
              controller: controller,
              itemExtent: 60,
              perspective: 0.003,
              diameterRatio: 1.8,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: onChanged,
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: count,
                builder: (context, index) {
                  final isSelected = index == selectedValue;
                  return Center(
                    child: Text(
                      index.toString().padLeft(2, '0'),
                      style: TextStyle(
                        fontSize: isSelected ? 44 : 30,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w300,
                        color: isSelected
                            ? Colors.grey.shade800
                            : Colors.grey.shade400,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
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
                        fontSize: 18,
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
                child: Column(
                  children: [
                    const SizedBox(height: 24),

                    // 스크롤 피커
                    Expanded(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // 선택 영역 하이라이트
                          Container(
                            height: 60,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF7DD8C6).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          Row(
                            children: [
                              const SizedBox(width: 16),
                              _buildPicker(
                                label: '시간',
                                count: 24,
                                controller: _hrController,
                                selectedValue: _selectedHr,
                                onChanged: (v) =>
                                    setState(() => _selectedHr = v),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  ':',
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                              _buildPicker(
                                label: '분',
                                count: 60,
                                controller: _minController,
                                selectedValue: _selectedMin,
                                onChanged: (v) =>
                                    setState(() => _selectedMin = v),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  ':',
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                              _buildPicker(
                                label: '초',
                                count: 60,
                                controller: _secController,
                                selectedValue: _selectedSec,
                                onChanged: (v) =>
                                    setState(() => _selectedSec = v),
                              ),
                              const SizedBox(width: 16),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // 프리셋 버튼 (5분, 15분, 30분)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: _quickPresets.map((minutes) {
                          return GestureDetector(
                            onTap: () => _applyPreset(minutes),
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: const Color(0xFF7DD8C6).withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '${minutes}분',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    // 시작 버튼
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _totalSeconds == 0
                              ? null
                              : () => Navigator.pop(context, _totalSeconds),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text(
                            '시작',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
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
