part of '../../../main.dart';

extension _SettingsSettings on _WispenHomeState {
  Widget settings() => Column(
    children: [
      pageHeader('Settings', 'Your profile and app preferences.'),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: box(),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Color(0xFFEAF3EC),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person_outline, color: forest),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profileName,
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Local profile · no account required',
                          style: TextStyle(color: muted, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  TextButton(onPressed: showProfile, child: Text('Edit')),
                ],
              ),
            ),
            SizedBox(height: 12),
            Container(
              decoration: box(),
              child: Column(
                children: [
                  settingsRow(
                    Icons.currency_exchange,
                    'Currency',
                    'Preferred currency: $currency',
                    onTap: chooseCurrency,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.palette_outlined,
                    'Appearance',
                    'Theme: ${wispenThemeMode.value.name}',
                    onTap: chooseThemeMode,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.account_balance_wallet_outlined,
                    'Accounts',
                    'Cash, bank and Mobile Money',
                    onTap: showAccounts,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.category_outlined,
                    'Categories',
                    'Manage your income and expense categories',
                    onTap: showCategories,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.lock_outline,
                    'App lock',
                    lockEnabled
                        ? 'Passcode enabled · manage biometric access'
                        : 'Protect Wispen with a passcode or biometrics',
                    onTap: configureLock,
                  ),
                  if (lockEnabled) ...[
                    Divider(height: 1, indent: 54),
                    settingsRow(
                      Icons.timer_outlined,
                      'Lock timing',
                      'Current setting: $lockMode',
                      onTap: configureLockTiming,
                    ),
                    Divider(height: 1, indent: 54),
                    settingsRow(
                      Icons.lock_rounded,
                      'Lock now',
                      'Hide your financial records until you unlock Wispen',
                      onTap: () => setState(() => isLocked = true),
                    ),
                  ],
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.workspace_premium_outlined,
                    'Wispen Plus',
                    'View store subscriptions and restore purchases',
                    onTap: showPremium,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.backup_outlined,
                    'Backup & restore',
                    'Manage a local backup',
                    onTap: showBackupRestore,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.repeat_rounded,
                    'Recurring transactions',
                    'Review expected income and regular expenses',
                    onTap: showRecurringRules,
                  ),
                  Divider(height: 1, indent: 54),
                  settingsRow(
                    Icons.file_download_outlined,
                    'Export data',
                    'CSV, Excel or PDF',
                    onTap: chooseExportFormat,
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: box(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Private by design',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Core features work offline. Your finance data is stored locally on this device.',
                    style: TextStyle(color: muted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
