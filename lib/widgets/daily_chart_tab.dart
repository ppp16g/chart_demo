import 'package:flutter/material.dart';

import '../models/sensor_data.dart';
import 'sensor_chart_widget.dart';

class DailyChartTab extends StatelessWidget {
  const DailyChartTab({super.key});

  @override
  Widget build(BuildContext context) {
    // サンプルデータ（画像から読み取った値）
    final pm25Data = [
      SensorData(label: '2', todayValue: 3, yesterdayValue: 0),
      SensorData(label: '4', todayValue: 4, yesterdayValue: 2),
      SensorData(label: '6', todayValue: 3, yesterdayValue: 2),
      SensorData(label: '8', todayValue: 2, yesterdayValue: 3),
      SensorData(label: '10', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '12', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '14', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '16', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '18', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '20', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '22', todayValue: 0, yesterdayValue: 2),
      SensorData(label: '24', todayValue: 0, yesterdayValue: 4),
    ];

    final dustData = [
      SensorData(label: '2', todayValue: 2, yesterdayValue: 2),
      SensorData(label: '4', todayValue: 1, yesterdayValue: 2),
      SensorData(label: '6', todayValue: 0, yesterdayValue: 1),
      SensorData(label: '8', todayValue: 1, yesterdayValue: 1),
      SensorData(label: '10', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '12', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '14', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '16', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '18', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '20', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '22', todayValue: 0, yesterdayValue: 1),
      SensorData(label: '24', todayValue: 0, yesterdayValue: 2),
    ];

    final odorData = [
      SensorData(label: '2', todayValue: 1, yesterdayValue: 2),
      SensorData(label: '4', todayValue: 1, yesterdayValue: 0),
      SensorData(label: '6', todayValue: 1, yesterdayValue: 0),
      SensorData(label: '8', todayValue: 3, yesterdayValue: 0),
      SensorData(label: '10', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '12', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '14', todayValue: 1, yesterdayValue: 0),
      SensorData(label: '16', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '18', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '20', todayValue: 0, yesterdayValue: 1),
      SensorData(label: '22', todayValue: 0, yesterdayValue: 0),
      SensorData(label: '24', todayValue: 0, yesterdayValue: 2),
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        SensorChartWidget(
          title: 'PM2.5',
          data: pm25Data,
          todayCount: 0,
          yesterdayCount: 0,
          maxValue: 4,
        ),
        const SizedBox(height: 24),
        SensorChartWidget(
          title: 'ホコリ',
          data: dustData,
          todayCount: 0,
          yesterdayCount: 0,
          maxValue: 2,
        ),
        const SizedBox(height: 24),
        SensorChartWidget(
          title: 'ニオイ',
          data: odorData,
          todayCount: 1,
          yesterdayCount: 0,
          maxValue: 3,
        ),
      ],
    );
  }
}
