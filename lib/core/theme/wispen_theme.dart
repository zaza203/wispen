part of '../../main.dart';

final ValueNotifier<ThemeMode> wispenThemeMode = ValueNotifier(ThemeMode.light);

class WispenPalette {
  const WispenPalette({
    required this.primary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.text,
    required this.mutedText,
    required this.positive,
    required this.negative,
    required this.border,
    required this.softSurface,
  });

  final Color primary;
  final Color accent;
  final Color background;
  final Color surface;
  final Color text;
  final Color mutedText;
  final Color positive;
  final Color negative;
  final Color border;
  final Color softSurface;

  static const light = WispenPalette(
    primary: Color(0xFF06483F),
    accent: Color(0xFF17805F),
    background: Color(0xFFF6F8F5),
    surface: Color(0xFFFFFFFF),
    text: Color(0xFF173C35),
    mutedText: Color(0xFF748780),
    positive: Color(0xFF17805F),
    negative: Color(0xFFE47760),
    border: Color(0xFFE2EAE4),
    softSurface: Color(0xFFEAF3EC),
  );

  static const dark = WispenPalette(
    primary: Color(0xFF83CDB1),
    accent: Color(0xFF70C39F),
    background: Color(0xFF101A17),
    surface: Color(0xFF192520),
    text: Color(0xFFE4F0E9),
    mutedText: Color(0xFFA0B2A9),
    positive: Color(0xFF83CDB1),
    negative: Color(0xFFFF9B83),
    border: Color(0xFF34443B),
    softSurface: Color(0xFF26382F),
  );

  static bool get isDark {
    if (wispenThemeMode.value == ThemeMode.dark) return true;
    if (wispenThemeMode.value == ThemeMode.system) {
      return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark;
    }
    return false;
  }

  static WispenPalette get current => isDark ? dark : light;
}

Color get forest => WispenPalette.current.primary;
Color get leaf => WispenPalette.current.accent;
Color get paper => WispenPalette.current.background;
Color get ink => WispenPalette.current.text;
Color get muted => WispenPalette.current.mutedText;
Color get coral => WispenPalette.current.negative;
Color get surfaceColor => WispenPalette.current.surface;
Color get borderColor => WispenPalette.current.border;
Color get softSurfaceColor => WispenPalette.current.softSurface;

class WispenTheme {
  static ThemeData get light => _build(WispenPalette.light, Brightness.light);
  static ThemeData get dark => _build(WispenPalette.dark, Brightness.dark);

  static ThemeData _build(WispenPalette palette, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: palette.primary,
      brightness: brightness,
      primary: palette.primary,
      secondary: palette.accent,
      surface: palette.surface,
      error: palette.negative,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: palette.background,
      canvasColor: palette.background,
      dividerColor: palette.border,
      fontFamily: 'Roboto',
      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        foregroundColor: palette.text,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: palette.text,
          fontSize: 24,
          fontWeight: FontWeight.w800,
        ),
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: palette.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: palette.accent, width: 1.4),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.surface,
        indicatorColor: palette.softSurface,
        labelTextStyle: WidgetStatePropertyAll(TextStyle(color: palette.text)),
      ),
      popupMenuTheme: PopupMenuThemeData(color: palette.surface),
      dialogTheme: DialogThemeData(backgroundColor: palette.surface),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surface,
        modalBackgroundColor: palette.surface,
      ),
    );
  }
}
