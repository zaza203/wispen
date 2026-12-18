part of '../../../main.dart';

extension _ActivityActivity on _WispenHomeState {
  Widget activity() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      pageHeader('Activity', 'Every income and expense, in one place.'),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              onChanged: (value) =>
                  setState(() => activityQuery = value.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search transactions',
                prefixIcon: Icon(Icons.search_rounded),
                isDense: true,
              ),
            ),
            SizedBox(height: 9),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final filter in [
                    'All',
                    'Income',
                    'Expenses',
                    'Transfers',
                  ])
                    Padding(
                      padding: const EdgeInsets.only(right: 7),
                      child: ChoiceChip(
                        label: Text(filter == 'Income' ? 'Incoming' : filter),
                        selected: activityFilter == filter,
                        onSelected: (_) =>
                            setState(() => activityFilter = filter),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Expanded(child: _activityPeriodControl()),
                SizedBox(width: 8),
                _activityFilterControl(),
                SizedBox(width: 3),
                IconButton(
                  tooltip: 'Export this view',
                  onPressed: () => chooseExportFormat(activityFilters: true),
                  icon: Icon(Icons.file_download_outlined, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
      Expanded(child: _activityResults()),
    ],
  );
}
