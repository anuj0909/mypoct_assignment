class DateStripDay {
  const DateStripDay({required this.date, required this.isSelected});

  final DateTime date;
  final bool isSelected;

  String get weekdayLabel {
    const labels = <int, String>{
      DateTime.monday: 'MON',
      DateTime.tuesday: 'TUE',
      DateTime.wednesday: 'WED',
      DateTime.thursday: 'THU',
      DateTime.friday: 'FRI',
      DateTime.saturday: 'SAT',
      DateTime.sunday: 'SUN',
    };
    return labels[date.weekday]!;
  }

  String get dayNumber => date.day.toString().padLeft(2, '0');
}
