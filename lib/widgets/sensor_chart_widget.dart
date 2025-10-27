import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/sensor_data.dart';

class SensorChartWidget extends StatelessWidget {
  final String title;
  final List<SensorData> data;
  final int todayCount;
  final int yesterdayCount;
  final double maxValue;

  const SensorChartWidget({
    super.key,
    required this.title,
    required this.data,
    required this.todayCount,
    required this.yesterdayCount,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerBackgroundColor =
        isDark ? const Color(0xFF3D3D3D) : const Color(0xFFF5F5F5);
    final chartBackgroundColor =
        isDark ? const Color(0xFF2D2D2D) : Colors.white;
    final textColor = isDark ? Colors.white70 : Colors.black54;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: headerBackgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: chartBackgroundColor,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('今日:', style: TextStyle(fontSize: 12, color: textColor)),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 56,
                    child: Text(
                      '$todayCount回',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text('昨日:', style: TextStyle(fontSize: 12, color: textColor)),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 56,
                    child: Text(
                      '$yesterdayCount回',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.center,
                    groupsSpace: 20,
                    maxY: maxValue + 1,
                    barTouchData: BarTouchData(enabled: false),
                    titlesData: FlTitlesData(
                      show: true,
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final rawIndex = value.toInt();
                            if ((value - rawIndex).abs() > 0.01) {
                              return const SizedBox.shrink();
                            }
                            final index = rawIndex;
                            if (index >= 0 && index < data.length) {
                              final label = data[index].label;
                              final isHighlighted = label == '14';
                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: SizedBox(
                                  width: 28,
                                  child: Text(
                                    label,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: isHighlighted
                                          ? const Color(0xFF4CAF50)
                                          : textColor,
                                      fontSize: 11,
                                      fontWeight: isHighlighted
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures()
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          getTitlesWidget: (value, meta) {
                            if (value == maxValue) {
                              return SizedBox(
                                width: 32,
                                child: Text(
                                  '${value.toInt()}\n回',
                                  style: TextStyle(
                                      color: textColor,
                                      fontSize: 10,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures()
                                      ]),
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 1,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: isDark
                              ? Colors.white.withOpacity(0.1)
                              : Colors.black.withOpacity(0.1),
                          strokeWidth: 1,
                        );
                      },
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border(
                        left: BorderSide(color: textColor, width: 1),
                        bottom: BorderSide(color: textColor, width: 1),
                      ),
                    ),
                    barGroups: _createBarGroups(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('時', style: TextStyle(fontSize: 11, color: textColor)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<BarChartGroupData> _createBarGroups() {
    return List.generate(data.length, (index) {
      final item = data[index];

      return BarChartGroupData(
        x: index,
        barsSpace: -16,
        barRods: [
          _buildTodayRod(item.todayValue),
          _buildYesterdayRod(item.yesterdayValue),
        ],
      );
    });
  }

  BarChartRodData _buildTodayRod(double value) {
    final hasValue = value > 0;
    return BarChartRodData(
      toY: hasValue ? value : 0.0001,
      color: hasValue ? const Color(0xFF4CAF50) : Colors.transparent,
      width: 16,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(2),
        topRight: Radius.circular(2),
      ),
    );
  }

  BarChartRodData _buildYesterdayRod(double value) {
    final hasValue = value > 0;
    return BarChartRodData(
      toY: hasValue ? value : 0.0001,
      color: Colors.transparent,
      width: 16,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(2),
        topRight: Radius.circular(2),
      ),
      gradient: hasValue
          ? const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.transparent,
                Colors.transparent,
                Colors.grey,
                Colors.grey,
              ],
              stops: [0.0, 0.5, 0.5, 1.0],
            )
          : null,
    );
  }
}
