import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/sensor_data.dart';

class WeeklySensorChartWidget extends StatelessWidget {
  final String title;
  final List<WeeklySensorData> data;
  final int thisWeekCount;
  final int lastWeekCount;
  final double maxValue;

  const WeeklySensorChartWidget({
    super.key,
    required this.title,
    required this.data,
    required this.thisWeekCount,
    required this.lastWeekCount,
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
                  Text('今週:', style: TextStyle(fontSize: 12, color: textColor)),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 56,
                    child: Text(
                      '$thisWeekCount回',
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
                  Text('先週:', style: TextStyle(fontSize: 12, color: textColor)),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 56,
                    child: Text(
                      '$lastWeekCount回',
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
                    maxY: maxValue + 2,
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
                              final label = data[index].dayLabel;
                              final isHighlighted = label == '月';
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
                                      fontSize: 12,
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
                          reservedSize: 35,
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
                      horizontalInterval: maxValue / 3,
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
        barsSpace: -24,
        barRods: [
          _buildThisWeekRod(item.thisWeekValue),
          _buildLastWeekRod(item.lastWeekValue),
        ],
      );
    });
  }

  BarChartRodData _buildThisWeekRod(double value) {
    final hasValue = value > 0;
    return BarChartRodData(
      toY: hasValue ? value : 0.0001,
      color: hasValue ? const Color(0xFF4CAF50) : Colors.transparent,
      width: 24,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(2),
        topRight: Radius.circular(2),
      ),
    );
  }

  BarChartRodData _buildLastWeekRod(double value) {
    final hasValue = value > 0;
    return BarChartRodData(
      toY: hasValue ? value : 0.0001,
      color: Colors.transparent,
      width: 24,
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
