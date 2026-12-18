part of '../main.dart';

class _WispenHomeState extends State<WispenHome> with WidgetsBindingObserver {
  int tab = 0;
  String selectedPeriod = 'This month';
  DateTimeRange? customDashboardRange;
  String activityFilter = 'All';
  String activityPeriod = 'This month';
  DateTimeRange? customActivityRange;
  String activityQuery = '';
  String activityPaymentMethod = 'All methods';
  String activityCategory = 'All categories';
  late String currency = widget.initialCurrency;
  late String profileName = widget.initialName;
  late bool showWelcome = widget.needsWelcome;
  late bool lockEnabled = widget.initialLockEnabled;
  late String lockMode = widget.initialLockMode;
  late bool autoBackupEnabled = widget.initialAutoBackupEnabled;
  late bool isLocked = widget.initialLockEnabled;
  DateTime? _backgroundedAt;
  final TextEditingController unlockController = TextEditingController();
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;
  List<ProductDetails> _storeProducts = [];
  bool _storeAvailable = false;
  String _purchaseMessage = 'Store status has not been checked.';
  static const _monthlyProductId = String.fromEnvironment(
    'WISPEN_IAP_MONTHLY_ID',
  );
  static const _annualProductId = String.fromEnvironment(
    'WISPEN_IAP_ANNUAL_ID',
  );
  static const _lifetimeProductId = String.fromEnvironment(
    'WISPEN_IAP_LIFETIME_ID',
  );
  bool hideBalance = false;
  final labels = ['Home', 'Activity', 'Budgets', 'Reports', 'Settings'];
  final icons = [
    Icons.home_rounded,
    Icons.swap_vert_rounded,
    Icons.pie_chart_outline_rounded,
    Icons.bar_chart_rounded,
    Icons.settings_outlined,
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _runScheduledLocalBackup();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _purchaseSubscription?.cancel();
    unlockController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _backgroundedAt = DateTime.now();
      if (lockEnabled && lockMode == 'immediately' && mounted) {
        setState(() => isLocked = true);
      }
    } else if (state == AppLifecycleState.resumed) {
      final backgroundedAt = _backgroundedAt;
      _backgroundedAt = null;
      final threshold = switch (lockMode) {
        '30 seconds' => const Duration(seconds: 30),
        '1 minute' => const Duration(minutes: 1),
        '5 minutes' => const Duration(minutes: 5),
        'manual' => null,
        _ => Duration.zero,
      };
      if (lockEnabled &&
          threshold != null &&
          backgroundedAt != null &&
          DateTime.now().difference(backgroundedAt) >= threshold &&
          mounted) {
        setState(() => isLocked = true);
      }
    }
  }

  (DateTime, DateTime) _periodBounds(
    DateTime now, {
    String? period,
    DateTimeRange? customRange,
  }) {
    final today = DateTime(now.year, now.month, now.day);
    final activePeriod = period ?? selectedPeriod;
    if (activePeriod == 'Custom period' && customRange != null) {
      return (
        DateTime(
          customRange.start.year,
          customRange.start.month,
          customRange.start.day,
        ),
        DateTime(
          customRange.end.year,
          customRange.end.month,
          customRange.end.day,
        ).add(const Duration(days: 1)),
      );
    }
    switch (activePeriod) {
      case 'Today':
        return (today, today.add(const Duration(days: 1)));
      case 'Yesterday':
        return (today.subtract(const Duration(days: 1)), today);
      case 'This week':
        final start = today.subtract(Duration(days: today.weekday - 1));
        return (start, start.add(const Duration(days: 7)));
      case 'Last week':
        final end = today.subtract(Duration(days: today.weekday - 1));
        return (end.subtract(const Duration(days: 7)), end);
      case 'Last month':
        final start = DateTime(now.year, now.month - 1);
        return (start, DateTime(now.year, now.month));
      case 'This quarter':
        final month = ((now.month - 1) ~/ 3) * 3 + 1;
        final start = DateTime(now.year, month);
        return (start, DateTime(now.year, month + 3));
      case 'This year':
        return (DateTime(now.year), DateTime(now.year + 1));
      default:
        return (
          DateTime(now.year, now.month),
          DateTime(now.year, now.month + 1),
        );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: isLocked
          ? lockScreen()
          : showWelcome
          ? welcomeScreen()
          : Material(
              color: paper,
              child: IndexedStack(
                index: tab,
                children: [
                  dashboard(),
                  activity(),
                  budgets(),
                  reports(),
                  settings(),
                ],
              ),
            ),
    ),
    bottomNavigationBar: showWelcome || isLocked
        ? null
        : Material(
            color: surfaceColor,
            child: SafeArea(
              top: false,
              child: Container(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: borderColor)),
                ),
                padding: const EdgeInsets.fromLTRB(7, 6, 7, 8),
                child: SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      for (var i = 0; i < 5; i++)
                        Expanded(
                          child: i == 2
                              ? Center(
                                  child: SizedBox(
                                    width: 48,
                                    height: 48,
                                    child: FloatingActionButton(
                                      onPressed: () => showTransaction(),
                                      backgroundColor: forest,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      shape: const CircleBorder(),
                                      child: Icon(Icons.add_rounded, size: 27),
                                    ),
                                  ),
                                )
                              : InkWell(
                                  onTap: () => setState(() => tab = i),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 4,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          icons[i],
                                          size: 21,
                                          color: tab == i
                                              ? forest
                                              : const Color(0xFF9AA8A1),
                                        ),
                                        SizedBox(height: 3),
                                        Text(
                                          labels[i],
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: tab == i
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: tab == i
                                                ? forest
                                                : const Color(0xFF83938B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
  );
}
