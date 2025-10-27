class SensorData {
  final String label;
  final double todayValue;
  final double yesterdayValue;

  SensorData({
    required this.label,
    required this.todayValue,
    required this.yesterdayValue,
  });
}

class WeeklySensorData {
  final String dayLabel;
  final double thisWeekValue;
  final double lastWeekValue;

  WeeklySensorData({
    required this.dayLabel,
    required this.thisWeekValue,
    required this.lastWeekValue,
  });
}
