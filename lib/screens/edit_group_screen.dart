import 'package:flutter/material.dart';
import '../models/timer_model.dart';
import 'edit_group2_screen.dart';
import 'add_new_group_screen.dart';

class EditGroupScreen extends StatefulWidget {
  final List<CategoryModel> categories;
  final Function(List<CategoryModel>) onSave;

  const EditGroupScreen({
    super.key,
    required this.categories,
    required this.onSave,
  });

  @override
  State<EditGroupScreen> createState() => _EditGroupScreenState();
}

class _EditGroupScreenState extends State<EditGroupScreen> {
  String? _selectedCategory;
  bool _categoryOpen = false;
  late List<CategoryModel> _categories;

  @override
  void initState() {
    super.initState();
    _categories = List.from(widget.categories);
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
                    child: const Text(
                      'MY STICKY TIMERS',
                      style: TextStyle(
                        fontFamily: 'Capriola',
                        color: Color(0xFF888888),
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.settings,
                    color: Color(0xFF888888),
                    size: 26,
                  ),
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
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Category to Edit',
                      style: TextStyle(
                        fontFamily: 'Capriola',
                        color: Color(0xFF888888),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // 카테고리 목록
                    Expanded(
                      child: ListView.separated(
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final cat = _categories[index];
                          return ListTile(
                            title: Text(
                              cat.name,
                              style: const TextStyle(
                                fontFamily: 'Capriola',
                                color: Color(0xFF888888),
                                fontSize: 15,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // 편집 버튼
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Color(0xFF7DD8C6),
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _selectedCategory = cat.name;
                                      _categoryOpen = false;
                                    });
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => EditGroup2Screen(
                                          category: cat,
                                          allCategories: _categories,
                                          onSave: (updatedCat) {
                                            setState(() {
                                              final i = _categories.indexWhere(
                                                (c) =>
                                                    c.name == updatedCat.name,
                                              );
                                              if (i != -1) {
                                                _categories[i] = updatedCat;
                                              }
                                              widget.onSave(_categories);
                                            });
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                // 삭제 버튼
                                IconButton(
                                  icon: Icon(
                                    Icons.delete,
                                    color: cat.name == 'NO CATEGORY'
                                        ? Colors.grey.shade300
                                        : Colors.redAccent,
                                    size: 20,
                                  ),
                                  onPressed: cat.name == 'NO CATEGORY'
                                      ? null
                                      : () {
                                          showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              title: const Text(
                                                '카테고리 삭제',
                                                style: TextStyle(
                                                  fontFamily: 'Capriola',
                                                ),
                                              ),
                                              content: Text(
                                                '${cat.name} 을 삭제할까요?',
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
                                                      color: Color(0xFF7DD8C6),
                                                    ),
                                                  ),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    setState(
                                                      () => _categories
                                                          .removeAt(index),
                                                    );
                                                    widget.onSave(_categories);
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
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 새 카테고리 추가 버튼
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddNewGroupScreen(
                                onAdd: (newCategory) {
                                  setState(() => _categories.add(newCategory));
                                  widget.onSave(_categories);
                                },
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7DD8C6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.add, color: Colors.white),
                        label: const Text(
                          'Add New Category',
                          style: TextStyle(
                            fontFamily: 'Capriola',
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Save 버튼
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          widget.onSave(_categories);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7DD8C6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Save',
                          style: TextStyle(
                            fontFamily: 'Capriola',
                            color: Colors.white,
                            fontSize: 15,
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
