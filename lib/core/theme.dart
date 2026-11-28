import 'package:flutter/material.dart';

/// Teks/ikon di atas warna fill palet (biru, hijau, oranye, merah).
/// Kontrasnya tinggi di semua fill, Light maupun Dark.
const ink = Color(0xFF111111);

/// Palet khusus Fiday (di luar ColorScheme Material).
/// Ambil lewat `KlockPalette.of(context)`.
///
/// Sumber warna: skala Blue / Green / Orange / Red (D60..L60).
/// - Light mode: fill = L60 (pastel), warna kuat = Base Light / D20, hero = D20.
/// - Dark mode : fill = L20, warna kuat = Base Dark, hero = D40.
@immutable
class KlockPalette extends ThemeExtension<KlockPalette> {
  const KlockPalette({
    required this.bg,
    required this.card,
    required this.cardSoft,
    required this.hairline,
    required this.hero,
    required this.onHero,
    required this.blue,
    required this.green,
    required this.orange,
    required this.red,
    required this.accent,
    required this.greenFill,
    required this.orangeFill,
    required this.soft,
    required this.onSoft,
    required this.cta,
    required this.onCta,
    required this.navBg,
    required this.onNav,
    required this.mascot,
  });

  final Color bg, card, cardSoft, hairline;
  final Color hero, onHero;

  /// Warna kuat (ikon, titik, cincin, centang). Bukan untuk latar teks.
  final Color blue, green, orange, red;

  /// Fill lembut untuk latar yang berisi teks [ink]: aksen (biru), tepat waktu, telat.
  final Color accent, greenFill, orangeFill;

  /// Wadah lembut bernuansa biru (avatar, badge, ikon bulat) + warna teksnya.
  final Color soft, onSoft;
  final Color cta, onCta;
  final Color navBg, onNav;
  final Color mascot;

  /// Urutan warna untuk reminder.
  List<Color> get swatches => [blue, green, orange, red];

  static const light = KlockPalette(
    bg: Color(0xFFF7F7F7),
    card: Color(0xFFFFFFFF),
    cardSoft: Color(0xFFF0F1F3),
    hairline: Color(0xFFE4E5E8),
    hero: Color(0xFF1072CB),
    onHero: Color(0xFFFFFFFF),
    blue: Color(0xFF0085FE),
    green: Color(0xFF00952A),
    orange: Color(0xFFC76A00),
    red: Color(0xFFE92D2C),
    accent: Color(0xFFA3D2FE),
    greenFill: Color(0xFFA1EAB5),
    orangeFill: Color(0xFFFFD9AC),
    soft: Color(0xFFE1F0FF),
    onSoft: ink,
    cta: ink,
    onCta: Color(0xFFFFFFFF),
    navBg: ink,
    onNav: Color(0xFFFFFFFF),
    mascot: Color(0xFFF7D44C),
  );

  static const dark = KlockPalette(
    bg: Color(0xFF111111),
    card: Color(0xFF1C1C1E),
    cardSoft: Color(0xFF262628),
    hairline: Color(0xFF333336),
    hero: Color(0xFF005099),
    onHero: Color(0xFFFFFFFF),
    blue: Color(0xFF178FFF),
    green: Color(0xFF16CB4A),
    orange: Color(0xFFFF9F2E),
    red: Color(0xFFF84241),
    accent: Color(0xFF46A5FF),
    greenFill: Color(0xFF44D56E),
    orangeFill: Color(0xFFFFB258),
    soft: Color(0xFF1B3550),
    onSoft: Color(0xFFD6E9FF),
    cta: Color(0xFFF2F2F2),
    onCta: ink,
    navBg: Color(0xFF2B2B2E),
    onNav: Color(0xFFF2F2F2),
    mascot: Color(0xFFF7D44C),
  );

  static KlockPalette of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<KlockPalette>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  @override
  KlockPalette copyWith() => this;

  @override
  KlockPalette lerp(ThemeExtension<KlockPalette>? other, double t) {
    if (other is! KlockPalette) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return KlockPalette(
      bg: l(bg, other.bg),
      card: l(card, other.card),
      cardSoft: l(cardSoft, other.cardSoft),
      hairline: l(hairline, other.hairline),
      hero: l(hero, other.hero),
      onHero: l(onHero, other.onHero),
      blue: l(blue, other.blue),
      green: l(green, other.green),
      orange: l(orange, other.orange),
      red: l(red, other.red),
      accent: l(accent, other.accent),
      greenFill: l(greenFill, other.greenFill),
      orangeFill: l(orangeFill, other.orangeFill),
      soft: l(soft, other.soft),
      onSoft: l(onSoft, other.onSoft),
      cta: l(cta, other.cta),
      onCta: l(onCta, other.onCta),
      navBg: l(navBg, other.navBg),
      onNav: l(onNav, other.onNav),
      mascot: l(mascot, other.mascot),
    );
  }
}

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final p = dark ? KlockPalette.dark : KlockPalette.light;
  final text = dark ? const Color(0xFFF2F2F2) : ink;
  final scheme = ColorScheme(
    brightness: brightness,
    primary: dark ? const Color(0xFF72BCFD) : const Color(0xFF1072CB),
    onPrimary: dark ? ink : Colors.white,
    primaryContainer: p.soft,
    onPrimaryContainer: p.onSoft,
    secondary: p.greenFill,
    onSecondary: ink,
    secondaryContainer: p.cardSoft,
    onSecondaryContainer: text,
    tertiary: p.orangeFill,
    onTertiary: ink,
    error: dark ? const Color(0xFFFA8E8E) : const Color(0xFFB92324),
    onError: dark ? ink : Colors.white,
    surface: p.card,
    onSurface: text,
    onSurfaceVariant: dark ? const Color(0xFFA8A8AD) : const Color(0xFF5F6065),
    surfaceContainerLowest: p.card,
    surfaceContainerLow: p.card,
    surfaceContainer: p.cardSoft,
    surfaceContainerHigh: p.cardSoft,
    surfaceContainerHighest: p.cardSoft,
    outline: dark ? const Color(0xFF6E6E74) : const Color(0xFF8B8C92),
    outlineVariant: p.hairline,
    inverseSurface: p.cta,
    onInverseSurface: p.onCta,
    surfaceTint: Colors.transparent,
  );
  final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(999));
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    extensions: [p],
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      foregroundColor: scheme.onSurface,
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        letterSpacing: -.3,
        color: scheme.onSurface,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(height: 1.5, color: scheme.onSurface),
      titleLarge: TextStyle(fontWeight: FontWeight.w800, color: scheme.onSurface),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.cardSoft,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      labelStyle: TextStyle(color: scheme.onSurfaceVariant),
      prefixIconColor: scheme.onSurfaceVariant,
      suffixIconColor: scheme.onSurfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: scheme.primary, width: 1.6),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        elevation: 0,
        backgroundColor: p.cta,
        foregroundColor: p.onCta,
        disabledBackgroundColor: p.cardSoft,
        disabledForegroundColor: scheme.onSurfaceVariant.withValues(alpha: .6),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        shape: pill,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        foregroundColor: scheme.onSurface,
        side: BorderSide(color: scheme.onSurface.withValues(alpha: .18)),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        shape: pill,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: scheme.primary,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
        shape: pill,
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: p.card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        letterSpacing: -.3,
        color: scheme.onSurface,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: p.cta,
      contentTextStyle: TextStyle(color: p.onCta, fontWeight: FontWeight.w600),
      actionTextColor: scheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: p.cardSoft,
    ),
  );
}
