part of '../../../main.dart';

extension _ReportsPiechart on _WispenHomeState {
  Widget _pieChart(Map<String, int> values) {
    final palette = [
      leaf,
      coral,
      const Color(0xFF7182B0),
      const Color(0xFFCA8A4D),
      const Color(0xFFA477A7),
      const Color(0xFF4C91A8),
    ];
    final entries = values.entries.where((entry) => entry.value > 0).toList();
    if (entries.isEmpty)
      return emptyInline('No spending recorded in this period.');
    return Column(
      children: [
        SizedBox(
          height: 175,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 38,
              sectionsSpace: 2,
              sections: [
                for (var i = 0; i < entries.length; i++)
                  PieChartSectionData(
                    value: entries[i].value.toDouble(),
                    color: palette[i % palette.length],
                    radius: 56,
                    title:
                        '${(entries[i].value * 100 / entries.fold<int>(0, (sum, e) => sum + e.value)).round()}%',
                    titleStyle: TextStyle(
                      fontSize: 9,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        for (var i = 0; i < entries.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: palette[i % palette.length],
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 7),
                Expanded(
                  child: Text(
                    entries[i].key,
                    style: TextStyle(fontSize: 10, color: muted),
                  ),
                ),
                Text(
                  money(entries[i].value, currency),
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
