import 'package:flutter/material.dart';

import '../models/sensor_data.dart';
import 'weekly_sensor_chart_widget.dart';

class WeeklyChartTab extends StatelessWidget {
  const WeeklyChartTab({super.key});

  @override
  Widget build(BuildContext context) {
    // サンプルデータ（週次データ - 画像から読み取った値）
    final pm25WeeklyData = [
      WeeklySensorData(dayLabel: '日', thisWeekValue: 5, lastWeekValue: 4),
      WeeklySensorData(dayLabel: '月', thisWeekValue: 8, lastWeekValue: 6),
      WeeklySensorData(dayLabel: '火', thisWeekValue: 0, lastWeekValue: 7),
      WeeklySensorData(dayLabel: '水', thisWeekValue: 0, lastWeekValue: 6),
      WeeklySensorData(dayLabel: '木', thisWeekValue: 0, lastWeekValue: 5),
      WeeklySensorData(dayLabel: '金', thisWeekValue: 0, lastWeekValue: 3),
      WeeklySensorData(dayLabel: '土', thisWeekValue: 0, lastWeekValue: 3),
    ];

    final dustWeeklyData = [
      WeeklySensorData(dayLabel: '日', thisWeekValue: 4, lastWeekValue: 3),
      WeeklySensorData(dayLabel: '月', thisWeekValue: 10, lastWeekValue: 8),
      WeeklySensorData(dayLabel: '火', thisWeekValue: 0, lastWeekValue: 6),
      WeeklySensorData(dayLabel: '水', thisWeekValue: 0, lastWeekValue: 5),
      WeeklySensorData(dayLabel: '木', thisWeekValue: 0, lastWeekValue: 4),
      WeeklySensorData(dayLabel: '金', thisWeekValue: 0, lastWeekValue: 2),
      WeeklySensorData(dayLabel: '土', thisWeekValue: 0, lastWeekValue: 2),
    ];

    final odorWeeklyData = [
      WeeklySensorData(dayLabel: '日', thisWeekValue: 5, lastWeekValue: 4),
      WeeklySensorData(dayLabel: '月', thisWeekValue: 18, lastWeekValue: 15),
      WeeklySensorData(dayLabel: '火', thisWeekValue: 0, lastWeekValue: 16),
      WeeklySensorData(dayLabel: '水', thisWeekValue: 0, lastWeekValue: 12),
      WeeklySensorData(dayLabel: '木', thisWeekValue: 0, lastWeekValue: 11),
      WeeklySensorData(dayLabel: '金', thisWeekValue: 0, lastWeekValue: 7),
      WeeklySensorData(dayLabel: '土', thisWeekValue: 0, lastWeekValue: 5),
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        WeeklySensorChartWidget(
          title: 'PM2.5',
          data: pm25WeeklyData,
          thisWeekCount: 18,
          lastWeekCount: 15,
          maxValue: 18,
        ),
        const SizedBox(height: 24),
        WeeklySensorChartWidget(
          title: 'ホコリ',
          data: dustWeeklyData,
          thisWeekCount: 10,
          lastWeekCount: 8,
          maxValue: 10,
        ),
        const SizedBox(height: 24),
        WeeklySensorChartWidget(
          title: 'ニオイ',
          data: odorWeeklyData,
          thisWeekCount: 18,
          lastWeekCount: 15,
          maxValue: 18,
        ),
      ],
    );
  }
}
