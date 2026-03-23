class TimerModel {
  String name;
  String stickerPath;
  int durationSeconds;
  String category;

  TimerModel({
    required this.name,
    required this.stickerPath,
    required this.durationSeconds,
    required this.category,
  });

  String get displayDuration {
    final minutes = durationSeconds ~/ 60;
    final seconds = durationSeconds % 60;
    if (seconds == 0) {
      return '${minutes}Min';
    }
    return '${minutes}Min ${seconds}Sec';
  }

  // JSON으로 변환 (저장용)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'stickerPath': stickerPath,
      'durationSeconds': durationSeconds,
      'category': category,
    };
  }

  // JSON에서 불러오기
  factory TimerModel.fromJson(Map<String, dynamic> json) {
    return TimerModel(
      name: json['name'],
      stickerPath: json['stickerPath'],
      durationSeconds: json['durationSeconds'],
      category: json['category'],
    );
  }
}

class CategoryModel {
  String name;
  List<TimerModel> timers;

  CategoryModel({required this.name, required this.timers});

  // JSON으로 변환 (저장용)
  Map<String, dynamic> toJson() {
    return {'name': name, 'timers': timers.map((t) => t.toJson()).toList()};
  }

  // JSON에서 불러오기
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      name: json['name'],
      timers: (json['timers'] as List)
          .map((t) => TimerModel.fromJson(t))
          .toList(),
    );
  }
}
