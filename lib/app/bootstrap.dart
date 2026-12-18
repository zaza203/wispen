part of '../main.dart';

late final WispenDatabase db;
const secureStorage = FlutterSecureStorage();
final numberFmt = NumberFormat('#,##0', 'en_US');

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Cryptography.instance = FlutterCryptography.defaultInstance;
  var key = await secureStorage.read(key: 'wispen_database_key');
  if (key == null) {
    final random = Random.secure();
    key = List.generate(
      32,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    await secureStorage.write(key: 'wispen_database_key', value: key);
  }
  db = WispenDatabase(key);
  await db.customStatement('PRAGMA foreign_keys = ON');
  final preferences = await db.select(db.appPreferences).get();
  final saved = {for (final p in preferences) p.key: p.value};
  final hasPasscode = await secureStorage.read(key: 'wispen_pin_hash') != null;
  final appLockEnabled = saved['lock_enabled'] == 'true' && hasPasscode;
  if (saved['lock_enabled'] == 'true' && !hasPasscode) {
    await db
        .into(db.appPreferences)
        .insertOnConflictUpdate(
          AppPreferencesCompanion.insert(key: 'lock_enabled', value: 'false'),
        );
  }
  wispenThemeMode.value = switch (saved['theme_mode']) {
    'dark' => ThemeMode.dark,
    'system' => ThemeMode.system,
    _ => ThemeMode.light,
  };
  runApp(
    WispenApp(
      initialName: saved['profile_name'] ?? 'Your money',
      initialCurrency: saved['currency'] ?? 'XAF',
      needsWelcome: saved['welcome_done'] != 'true',
      lockEnabled: appLockEnabled,
      lockMode: saved['lock_mode'] ?? 'immediately',
      autoBackupEnabled: saved['auto_backup_enabled'] == 'true',
    ),
  );
}

class WispenApp extends StatelessWidget {
  const WispenApp({
    super.key,
    this.initialName = 'Your money',
    this.initialCurrency = 'XAF',
    this.needsWelcome = false,
    this.lockEnabled = false,
    this.lockMode = 'immediately',
    this.autoBackupEnabled = false,
  });
  final String initialName;
  final String initialCurrency;
  final bool needsWelcome;
  final bool lockEnabled;
  final String lockMode;
  final bool autoBackupEnabled;
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<ThemeMode>(
    valueListenable: wispenThemeMode,
    builder: (context, mode, _) => MaterialApp(
      title: 'wispen',
      debugShowCheckedModeBanner: false,
      theme: WispenTheme.light,
      darkTheme: WispenTheme.dark,
      themeMode: mode,
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: WispenPalette.current.background,
          statusBarIconBrightness: WispenPalette.isDark
              ? Brightness.light
              : Brightness.dark,
          statusBarBrightness: WispenPalette.isDark
              ? Brightness.dark
              : Brightness.light,
          systemNavigationBarColor: WispenPalette.current.surface,
          systemNavigationBarIconBrightness: WispenPalette.isDark
              ? Brightness.light
              : Brightness.dark,
          systemNavigationBarDividerColor: WispenPalette.current.border,
        ),
        child: child ?? const SizedBox.shrink(),
      ),
      home: WispenHome(
        initialName: initialName,
        initialCurrency: initialCurrency,
        needsWelcome: needsWelcome,
        initialLockEnabled: lockEnabled,
        initialLockMode: lockMode,
        initialAutoBackupEnabled: autoBackupEnabled,
      ),
    ),
  );
}

String money(int amount, String currency) {
  final precision = ['XAF', 'XOF', 'JPY'].contains(currency) ? 0 : 2;
  final display = precision == 0
      ? numberFmt.format(amount)
      : NumberFormat('#,##0.00', 'en_US').format(amount / 100);
  return '$display $currency';
}

int? parseMinorUnits(String input, String currency) {
  final precision = ['XAF', 'XOF', 'JPY'].contains(currency) ? 0 : 2;
  final match = RegExp(r'^(\d+)(?:\.(\d+))?$').firstMatch(input.trim());
  if (match == null) return null;
  final fraction = match.group(2) ?? '';
  if (fraction.length > precision) return null;
  final scale = precision == 0 ? 1 : 100;
  return int.parse(match.group(1)!) * scale +
      (precision == 0 ? 0 : int.parse(fraction.padRight(precision, '0')));
}

String minorUnitsInput(int amount, String currency) {
  if (['XAF', 'XOF', 'JPY'].contains(currency)) return amount.toString();
  return '${amount ~/ 100}.${(amount % 100).toString().padLeft(2, '0')}';
}

const expenseCats = [
  'Food & groceries',
  'Rent & accommodation',
  'Transport',
  'Internet & data',
  'Education',
  'Health',
  'Utilities',
  'Household supplies',
  'Entertainment',
  'Personal care',
  'Clothing',
  'Family support',
  'Debt repayment',
  'Other expenses',
];
const incomeCats = [
  'Salary',
  'Business income',
  'Freelance income',
  'Teaching / tutoring',
  'Investment income',
  'Gifts',
  'Allowances',
  'Other income',
];

class WispenHome extends StatefulWidget {
  const WispenHome({
    super.key,
    required this.initialName,
    required this.initialCurrency,
    required this.needsWelcome,
    required this.initialLockEnabled,
    required this.initialLockMode,
    required this.initialAutoBackupEnabled,
  });
  final String initialName;
  final String initialCurrency;
  final bool needsWelcome;
  final bool initialLockEnabled;
  final String initialLockMode;
  final bool initialAutoBackupEnabled;
  @override
  State<WispenHome> createState() => _WispenHomeState();
}
