// // lib/services/storage_service.dart
// import 'package:get_storage/get_storage.dart';
// import 'package:study_palnner_app/config/difficulty_config.dart';
// import 'package:study_palnner_app/models/subject.dart';

// class StorageService {
//   static final _box = GetStorage();

//   // حفظ كل المواد
//   static void saveSubjects(List<Subject> subjects) {
//     final data = subjects
//         .map(
//           (s) => {
//             'name': s.name,
//             'examDate': s.examDate.toIso8601String(),
//             'hoursPerDay': s.hoursPerDay,
//             'color': s.color,
//             'difficulty': s.difficulty.index,
//             'progress': s.progress.value,
//           },
//         )
//         .toList();
//     _box.write('subjects', data);
//   }

//   // تحميل المواد
//   static List<Subject> loadSubjects() {
//     final data = _box.read<List>('subjects');
//     if (data == null || data.isEmpty) return [];
//     return data
//         .map(
//           (s) => Subject(
//             name: s['name'],
//             examDate: DateTime.parse(s['examDate']),
//             hoursPerDay: s['hoursPerDay'],
//             color: s['color'],
//             difficulty: Difficulty.values[s['difficulty']],
//             initialProgress: s['progress'],
//           ),
//         )
//         .toList();
//   }

//   static void clear() => _box.erase();
// }

import 'package:get_storage/get_storage.dart';
import 'package:study_palnner_app/config/difficulty_config.dart';
import 'package:study_palnner_app/models/subject.dart';

class StorageService {
  static final _box = GetStorage();

  static void saveSubjects(List<Subject> subjects) {
    final data = subjects
        .map(
          (s) => {
            'name': s.name,
            'examDate': s.examDate.toIso8601String(),
            'hoursPerDay': s.hoursPerDay,
            'color': s.color,
            'difficulty': s.difficulty.index,
            'progress': s.progress.value,
          },
        )
        .toList();

    _box.write('subjects', data);
  }

  static List<Subject> loadSubjects() {
    final data = _box.read<List>('subjects');
    if (data == null || data.isEmpty) return [];

    return data.map((item) {
      final s = Map<String, dynamic>.from(item); // ← مهم جداً
      return Subject(
        name: s['name'] as String,
        examDate: DateTime.parse(s['examDate'] as String),
        hoursPerDay: s['hoursPerDay'] as int,
        color: s['color'] as int,
        difficulty: Difficulty.values[s['difficulty'] as int],
        initialProgress: (s['progress'] as num).toDouble(),
      );
    }).toList();
  }

  static void clear() => _box.erase();
}
