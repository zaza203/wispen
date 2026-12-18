part of '../../../main.dart';

extension _DashboardWelcomescreen on _WispenHomeState {
  Widget welcomeScreen() {
    final nameController = TextEditingController(
      text: profileName == 'Your money' ? '' : profileName,
    );
    var selectedCurrency = currency;
    return StatefulBuilder(
      builder: (context, refresh) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Image.asset(
              'assets/branding/wispen_wordmark_transparent.png',
              width: 150,
              height: 52,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
            ),
            SizedBox(height: 22),
            Text(
              'Take control of\nyour money.',
              style: TextStyle(
                fontSize: 34,
                height: 1.14,
                letterSpacing: -1.2,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'A calm, private space to plan, track and understand your money.',
              style: TextStyle(color: muted, height: 1.5, fontSize: 14),
            ),
            SizedBox(height: 24),
            for (final row in [
              (Icons.trending_up_rounded, 'Track income and everyday spending'),
              (
                Icons.pie_chart_outline_rounded,
                'Build budgets that fit your life',
              ),
              (Icons.bar_chart_rounded, 'Understand your financial reports'),
              (Icons.savings_outlined, 'Set savings goals and track progress'),
              (Icons.lock_outline_rounded, 'Your financial data stays private'),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 13),
                child: Row(
                  children: [
                    Icon(row.$1, size: 18, color: leaf),
                    SizedBox(width: 11),
                    Text(
                      row.$2,
                      style: TextStyle(
                        fontSize: 12,
                        color: ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 12),
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'What should we call you? (optional)',
              ),
            ),
            SizedBox(height: 10),
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => showCurrencyPicker(
                context: context,
                showFlag: true,
                showCurrencyName: true,
                showCurrencyCode: true,
                favorite: const ['XAF', 'XOF', 'USD', 'EUR'],
                onSelect: (selected) =>
                    refresh(() => selectedCurrency = selected.code),
              ),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Preferred currency',
                  suffixIcon: Icon(Icons.expand_more_rounded),
                ),
                child: Text(selectedCurrency),
              ),
            ),
            SizedBox(height: 17),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () async {
                  profileName = nameController.text.trim().isEmpty
                      ? 'Your money'
                      : nameController.text.trim();
                  currency = selectedCurrency;
                  await _savePreference('profile_name', profileName);
                  await _savePreference('currency', currency);
                  await _savePreference('welcome_done', 'true');
                  if (mounted) setState(() => showWelcome = false);
                },
                style: FilledButton.styleFrom(backgroundColor: forest),
                child: Text('Get started'),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                'No account required',
                style: TextStyle(color: muted, fontSize: 10),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
