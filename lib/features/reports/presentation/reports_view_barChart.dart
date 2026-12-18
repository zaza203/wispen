part of '../../../main.dart';

extension _ReportsBarchart on _WispenHomeState {
  Widget _barChart(
    List<String> labels,
    List<double> first, {
    List<double>? second,
  }) {
    final values = [...first, ...?second];
    final peak = values.isEmpty ? 1.0 : max(1.0, values.reduce(max));
    return SizedBox(
      height: 170,
      child: BarChart(
        BarChartData(
          maxY: peak * 1.15,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          barTouchData: const BarTouchData(enabled: true),
          titlesData: FlTitlesData(
            show: true,
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= labels.length)
                    return const SizedBox.shrink();
                  return SideTitleWidget(
                    meta: meta,
                    child: Text(
                      labels[index],
                      style: TextStyle(fontSize: 9, color: muted),
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(
            labels.length,
            (index) => BarChartGroupData(
              x: index,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: first[index],
                  color: leaf,
                  width: 12,
                  borderRadius: BorderRadius.circular(3),
                ),
                if (second != null)
                  BarChartRodData(
                    toY: second[index],
                    color: coral,
                    width: 12,
                    borderRadius: BorderRadius.circular(3),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
