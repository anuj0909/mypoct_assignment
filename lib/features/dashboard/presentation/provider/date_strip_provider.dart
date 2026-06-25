import 'package:riverpod/riverpod.dart';
import '../../data/models/date_strip_day.dart';

final selectedDateProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

final dateStripWeekProvider = Provider<List<DateStripDay>>((ref) {
  final selected = ref.watch(selectedDateProvider);
  final mondayOffset = selected.weekday - DateTime.monday;
  final monday = selected.subtract(Duration(days: mondayOffset));

  return List<DateStripDay>.generate(7, (i) {
    final day = monday.add(Duration(days: i));
    return DateStripDay(
      date: day,
      isSelected: day.year == selected.year &&
          day.month == selected.month &&
          day.day == selected.day,
    );
  });
});
