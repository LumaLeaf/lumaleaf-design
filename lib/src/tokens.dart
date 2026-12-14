import 'package:flutter/material.dart';

/// Graphite accent colors. Solid backgrounds always support white text.
enum InkPalette {
  graphite(0xFFE84B16, 0xFFFF7647, 0xFFCB3D0B),
  aurora(0xFF008364, 0xFF40DCB0, 0xFF00745B),
  nebula(0xFF7052D8, 0xFFAC96FF, 0xFF6645CB),
  cobalt(0xFF2562DA, 0xFF79AAFF, 0xFF2058C5),
  sakura(0xFFC5346B, 0xFFFF8EB2, 0xFFB52E60),
  mono(0xFF383A3D, 0xFFECEEF2, 0xFF35363A);

  const InkPalette(this._light, this._dark, this._solid);
  final int _light, _dark, _solid;
  Color accent(bool dark) => Color(dark ? _dark : _light);
  Color get solid => Color(_solid);
}

class InkColors {
  final Color canvas;
  final Color surface;
  final Color chrome;
  final Color chromeLine;
  final Color sidebar;
  final Color sidebarLine;
  final Color text;
  final Color textSecondary;
  final Color textTertiary;
  final Color accent;
  final Color accentSoft;
  final Color solid;
  final Color hover;
  final Color pressed;
  final Color hit;
  final Color hitCurrent;
  final Color shadow;
  final Color page;
  final Color pageText;
  final Color pageMuted;
  final Color pageRule;
  final Color scrollbar;

  const InkColors({
    required this.canvas,
    required this.surface,
    required this.chrome,
    required this.chromeLine,
    required this.sidebar,
    required this.sidebarLine,
    required this.text,
    required this.textSecondary,
    required this.textTertiary,
    required this.accent,
    required this.accentSoft,
    Color? solid,
    required this.hover,
    required this.pressed,
    required this.hit,
    required this.hitCurrent,
    required this.shadow,
    required this.page,
    required this.pageText,
    required this.pageMuted,
    required this.pageRule,
    required this.scrollbar,
  }) : solid = solid ?? accent;

  factory InkColors.graphite({
    bool isDark = false,
    InkPalette palette = InkPalette.graphite,
    Color? background,
  }) {
    final base = isDark ? dark : light;
    if (palette == InkPalette.graphite && background == null) return base;
    final accent = palette.accent(isDark);
    return InkColors(
      canvas: background ?? base.canvas,
      surface: base.surface,
      chrome: base.chrome,
      chromeLine: base.chromeLine,
      sidebar: base.sidebar,
      sidebarLine: base.sidebarLine,
      text: base.text,
      textSecondary: base.textSecondary,
      textTertiary: base.textTertiary,
      accent: accent,
      solid: palette.solid,
      accentSoft: Color.lerp(base.surface, accent, .11)!,
      hover: base.hover,
      pressed: base.pressed,
      hit: base.hit,
      hitCurrent: base.hitCurrent,
      shadow: base.shadow,
      page: base.page,
      pageText: base.pageText,
      pageMuted: base.pageMuted,
      pageRule: base.pageRule,
      scrollbar: base.scrollbar,
    );
  }

  static const light = InkColors(
    canvas: Color(0xFFE8E9EB),
    surface: Color(0xFFFFFFFF),
    chrome: Color(0xFFF6F6F7),
    chromeLine: Color(0xFFE5E5E8),
    sidebar: Color(0xFFF6F6F7),
    sidebarLine: Color(0xFFE5E5E8),
    text: Color(0xFF202125),
    textSecondary: Color(0xFF696B73),
    textTertiary: Color(0xFF777981),
    accent: Color(0xFFE84B16),
    solid: Color(0xFFCB3D0B),
    accentSoft: Color(0xFFFCEBE5),
    hover: Color(0x12202125),
    pressed: Color(0x20202125),
    hit: Color(0xFFFFDF6B),
    hitCurrent: Color(0xFFFFB020),
    shadow: Color(0x26000000),
    page: Color(0xFFFFFFFF),
    pageText: Color(0xFF23211E),
    pageMuted: Color(0xFF8A857C),
    pageRule: Color(0xFFE7E3DB),
    scrollbar: Color(0x33000000),
  );

  static const dark = InkColors(
    canvas: Color(0xFF1C1D20),
    surface: Color(0xFF26272B),
    chrome: Color(0xFF202125),
    chromeLine: Color(0xFF3D3E45),
    sidebar: Color(0xFF202125),
    sidebarLine: Color(0xFF3D3E45),
    text: Color(0xFFF4F4F6),
    textSecondary: Color(0xFFB1B2BB),
    textTertiary: Color(0xFF999AA2),
    accent: Color(0xFFFF7647),
    solid: Color(0xFFCB3D0B),
    accentSoft: Color(0xFF3E302E),
    hover: Color(0x12F4F4F6),
    pressed: Color(0x20F4F4F6),
    hit: Color(0xFFFFDF6B),
    hitCurrent: Color(0xFFFFB020),
    shadow: Color(0x66000000),
    page: Color(0xFFFFFFFF),
    pageText: Color(0xFF23211E),
    pageMuted: Color(0xFF8A857C),
    pageRule: Color(0xFFE7E3DB),
    scrollbar: Color(0x44FFFFFF),
  );
}

/// Direction B ("Paper") tokens: warm, editorial, low-chrome.
class PaperColors {
  static const canvas = Color(0xFFEDE5D7);
  static const surface = Color(0xFFFBF7EE);
  static const chrome = Color(0xFFF7F1E4);
  static const line = Color(0xFFDDD2BE);
  static const text = Color(0xFF2B2620);
  static const textSecondary = Color(0xFF6F665A);
  static const textTertiary = Color(0xFF9A8F7E);
  static const accent = Color(0xFF2F5D50);
  static const accentSoft = Color(0xFFE3EDE6);
  static const hit = Color(0xFFF3D98B);
  static const page = Color(0xFFFFFDF8);
  static const pageText = Color(0xFF2B2620);
  static const shadow = Color(0x2E3A2E18);
  static const capsule = Color(0xF2FBF7EE);
}

/// Type scale. `fontFamilyFallback` is explicit so CJK text never falls back to
/// tofu in any environment (tests included).
class T {
  static const _ui = 'Segoe UI';
  static const _cjk = ['Microsoft YaHei UI', 'Microsoft YaHei', 'Deng'];
  static const _mono = 'Consolas';

  static const ui11 = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 11,
    height: 1.25,
    letterSpacing: 0.1,
  );
  static const ui12 = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 12,
    height: 1.3,
    letterSpacing: 0.05,
  );
  static const ui13 = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 13,
    height: 1.3,
  );
  static const ui14 = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 14,
    height: 1.3,
  );
  static const ui16 = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 16,
    height: 1.3,
  );
  static const ui20 = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 20,
    height: 1.25,
    letterSpacing: -0.2,
  );

  /// Tabular numbers for page counters, zoom, sizes.
  static const num = TextStyle(
    fontFamily: _mono,
    fontFamilyFallback: _cjk,
    fontSize: 11.5,
    height: 1.2,
    letterSpacing: 0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const numSm = TextStyle(
    fontFamily: _mono,
    fontFamilyFallback: _cjk,
    fontSize: 10.5,
    height: 1.2,
    letterSpacing: 0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  // --- document page ---
  static const docKicker = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 7.5,
    height: 1.2,
    letterSpacing: 1.4,
  );
  static const docTitle = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 21,
    height: 1.35,
    letterSpacing: -0.2,
  );
  static const docAuthor = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 10,
    height: 1.5,
  );
  static const docLabel = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 8,
    height: 1.2,
    letterSpacing: 1.6,
  );
  static const docBody = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 10.0,
    height: 1.85,
    letterSpacing: 0.05,
  );
  static const docHeading = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 11.8,
    height: 1.45,
    letterSpacing: 0.1,
  );
  static const docCaption = TextStyle(
    fontFamily: _ui,
    fontFamilyFallback: _cjk,
    fontSize: 8.8,
    height: 1.5,
  );
  static const docPageNo = TextStyle(
    fontFamily: _mono,
    fontFamilyFallback: _cjk,
    fontSize: 8.5,
    height: 1.2,
  );
}

/// Spacing / metrics (logical pixels @ 100%).
class M {
  static const titleBar = 38.0;
  static const tabBar = 34.0;
  static const toolbar = 44.0;
  static const statusBar = 26.0;
  static const sidebar = 248.0;
  static const radius = 6.0;
  static const pageRadius = 2.0;
}
