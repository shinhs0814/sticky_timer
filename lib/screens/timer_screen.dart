import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:vibration/vibration.dart';
import '../models/timer_model.dart';
import 'customize_screen.dart';

class TimerScreen extends StatefulWidget {
  final TimerModel timer;

  const TimerScreen({super.key, required this.timer});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  late int _totalSeconds;
  bool _isRunning = false;
  bool _isFinished = false;
  bool _isSoundMode = true;

  @override
  void initState() {
    super.initState();
    _totalSeconds = widget.timer.durationSeconds;
  }

  void _startTimer() {
    setState(() => _isRunning = true);
    _tick();
  }

  void _tick() {
    if (!_isRunning) return;
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted || !_isRunning) return;
      setState(() {
        if (_totalSeconds > 0) {
          _totalSeconds--;
          _tick();
        } else {
          _isRunning = false;
          _isFinished = true;
          _playAlert();
        }
      });
    });
  }

  Future<void> _playAlert() async {
    if (_isSoundMode) {
      FlutterRingtonePlayer().playAlarm();
    } else {
      final bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        Vibration.vibrate(
          pattern: [0, 500, 200, 500, 200, 500],
          intensities: [0, 255, 0, 255, 0, 255],
        );
      }
    }
  }

  void _stopAlert() {
    FlutterRingtonePlayer().stop();
    Vibration.cancel();
  }

  void _pauseTimer() {
    setState(() => _isRunning = false);
  }

  void _resetTimer() {
    _stopAlert();
    setState(() {
      _isRunning = false;
      _isFinished = false;
      _totalSeconds = widget.timer.durationSeconds;
    });
  }

  String get _minutesDisplay =>
      (_totalSeconds ~/ 60).toString().padLeft(2, '0');
  String get _secondsDisplay => (_totalSeconds % 60).toString().padLeft(2, '0');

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
                children: [
                  GestureDetector(
                    onTap: () {
                      _stopAlert();
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    child: const Text(
                      'MY STICKY TIMERS',
                      style: TextStyle(
                        fontFamily: 'Capriola',
                        color: Color(0xFF888888),
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // 소리/진동 토글
                  GestureDetector(
                    onTap: () => setState(() => _isSoundMode = !_isSoundMode),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isSoundMode ? Icons.volume_up : Icons.vibration,
                            color: Colors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _isSoundMode ? '소리' : '진동',
                            style: const TextStyle(
                              fontFamily: 'Dongle',
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 스티커 + 타이머 이름 + 편집
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Image.asset(
                    widget.timer.stickerPath,
                    width: 52,
                    height: 52,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.timer, color: Colors.white, size: 52),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    widget.timer.name.toUpperCase(),
                    style: const TextStyle(
                      fontFamily: 'Capriola',
                      color: Colors.white,
                      fontSize: 20,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CustomizeScreen(
                            categories: const [],
                            onSave: (updated) {
                              setState(() {
                                widget.timer.name = updated.name;
                                widget.timer.stickerPath = updated.stickerPath;
                                widget.timer.durationSeconds =
                                    updated.durationSeconds;
                                _totalSeconds = updated.durationSeconds;
                                _isRunning = false;
                                _isFinished = false;
                              });
                            },
                            initialName: widget.timer.name,
                            initialSticker: widget.timer.stickerPath,
                            initialDuration: widget.timer.durationSeconds,
                          ),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.edit,
                      color: Colors.white.withOpacity(0.8),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),

            // 타이머 숫자
            Expanded(
              child: Center(
                child: _isFinished
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🎉', style: TextStyle(fontSize: 80)),
                          const SizedBox(height: 16),
                          const Text(
                            'DONE!',
                            style: TextStyle(
                              fontFamily: 'Capriola',
                              color: Colors.white,
                              fontSize: 64,
                            ),
                          ),
                          const SizedBox(height: 24),
                          GestureDetector(
                            onTap: _resetTimer,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                '다시 시작',
                                style: TextStyle(
                                  fontFamily: 'Dongle',
                                  color: Colors.white,
                                  fontSize: 22,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _minutesDisplay,
                            style: const TextStyle(
                              fontFamily: 'Capriola',
                              color: Colors.white,
                              fontSize: 130,
                              height: 1,
                            ),
                          ),
                          Text(
                            _secondsDisplay,
                            style: const TextStyle(
                              fontFamily: 'Capriola',
                              color: Colors.white,
                              fontSize: 130,
                              height: 1,
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            // 컨트롤 버튼
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ControlButton(
                    icon: Icons.more_horiz,
                    onTap: () {
                      _stopAlert();
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 16),
                  _ControlButton(
                    icon: _isRunning ? Icons.pause : Icons.play_arrow,
                    isMain: true,
                    onTap: _isRunning ? _pauseTimer : _startTimer,
                  ),
                  const SizedBox(width: 16),
                  _ControlButton(
                    icon: Icons.fast_forward,
                    onTap: () {
                      setState(() {
                        _totalSeconds = 0;
                        _isRunning = false;
                        _isFinished = true;
                      });
                      _playAlert();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isMain;

  const _ControlButton({
    required this.icon,
    required this.onTap,
    this.isMain = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isMain ? 72 : 54,
        height: isMain ? 72 : 54,
        decoration: BoxDecoration(
          color: isMain
              ? Colors.white.withOpacity(0.35)
              : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(icon, color: Colors.white, size: isMain ? 34 : 24),
      ),
    );
  }
}
