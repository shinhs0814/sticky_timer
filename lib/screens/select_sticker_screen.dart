import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectStickerScreen extends StatefulWidget {
  final String? initialSticker;

  const SelectStickerScreen({super.key, this.initialSticker});

  @override
  State<SelectStickerScreen> createState() => _SelectStickerScreenState();
}

class _SelectStickerScreenState extends State<SelectStickerScreen> {
  final List<Map<String, String>> stickers = const [
    {'name': 'music', 'path': 'assets/stickers/music.png'},
    {'name': 'yoga', 'path': 'assets/stickers/yogacat.png'},
    {'name': 'bath', 'path': 'assets/stickers/bath.png'},
    {'name': 'soup', 'path': 'assets/stickers/soup.png'},
    {'name': 'ricepot', 'path': 'assets/stickers/ricepot.png'},
    {'name': 'steamed rice', 'path': 'assets/stickers/steamed_rice.png'},
    {'name': 'toothbrush', 'path': 'assets/stickers/tooth_brush.png'},
    {'name': 'smiley', 'path': 'assets/stickers/smiley.png'},
    {'name': 'jumprope', 'path': 'assets/stickers/jumprope_cat.png'},
    {'name': 'book', 'path': 'assets/stickers/book.png'},
    {'name': 'todolist', 'path': 'assets/stickers/todolist.png'},
    {'name': 'controller', 'path': 'assets/stickers/controller.png'},
    {'name': 'jogging', 'path': 'assets/stickers/jogging.png'},
    {'name': 'plank', 'path': 'assets/stickers/plank_cat.png'},
    {'name': 'weight', 'path': 'assets/stickers/weight_cat.png'},
  ];

  String? _selectedSticker;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedSticker = widget.initialSticker;
  }

  List<Map<String, String>> get _filteredStickers {
    if (_searchQuery.isEmpty) return stickers;
    return stickers
        .where(
          (s) => s['name']!.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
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
                  Text(
                    'MY STICKY TIMERS',
                    style: TextStyle(
                      fontFamily: 'Capriola',
                      color: Colors.grey.shade600,
                      fontSize: 22,
                    ),
                  ),
                  Icon(Icons.settings, color: Colors.grey.shade500, size: 26),
                ],
              ),
            ),

            // 스티커 선택 카드
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    // 검색창
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        onChanged: (v) => setState(() => _searchQuery = v),
                        decoration: InputDecoration(
                          hintText: 'Search dates, tags, keywords',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                          suffixIcon: Icon(
                            Icons.search,
                            color: Colors.grey.shade400,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),

                    // 스티커 그리드
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 1,
                            ),
                        itemCount: _filteredStickers.length,
                        itemBuilder: (context, index) {
                          final sticker = _filteredStickers[index];
                          final isSelected =
                              _selectedSticker == sticker['path'];
                          return GestureDetector(
                            onTap: () {
                              setState(
                                () => _selectedSticker = sticker['path'],
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: isSelected
                                    ? Border.all(
                                        color: const Color(0xFF7DD8C6),
                                        width: 2,
                                      )
                                    : null,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Image.asset(
                                sticker['path']!,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.image, color: Colors.grey),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // select 버튼
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _selectedSticker == null
                              ? null
                              : () => Navigator.pop(context, _selectedSticker),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7DD8C6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'select',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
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
