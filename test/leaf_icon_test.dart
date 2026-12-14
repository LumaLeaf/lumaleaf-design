import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lumaleaf_design/lumaleaf_design.dart';

void main() {
  const ink = Color(0xff202125);

  testWidgets('All contours inherit icon size, ink and disabled opacity', (
    tester,
  ) async {
    for (final glyph in LeafGlyph.values) {
      await tester.pumpWidget(
        Center(
          child: IconTheme(
            data: const IconThemeData(size: 18, color: ink, opacity: .5),
            child: LeafIcon(glyph),
          ),
        ),
      );
      final icon = find.byType(LeafIcon);
      expect(tester.getSize(icon), const Size.square(18));
      // Paint stores widths as float32; the canvas matcher compares exactly.
      final expected = Paint()
        ..strokeWidth = glyph == LeafGlyph.hand ? 1.3 : 1.45;
      expect(
        icon,
        paints..path(
          style: PaintingStyle.stroke,
          strokeWidth: expected.strokeWidth,
          color: ink.withValues(alpha: .5),
        ),
        reason: glyph.name,
      );
    }
  });

  testWidgets('Toggling a bookmark fills the same silhouette', (tester) async {
    for (final active in [false, true, false]) {
      await tester.pumpWidget(
        Center(
          child: LeafIcon(
            LeafGlyph.bookmark,
            size: 16,
            color: ink,
            active: active,
          ),
        ),
      );
      final icon = find.byType(LeafIcon);
      expect(tester.getSize(icon), const Size.square(16));
      final pattern = paints;
      if (active) {
        pattern.path(style: PaintingStyle.fill, color: ink);
      }
      pattern.path(style: PaintingStyle.stroke, color: ink);
      expect(icon, pattern);
    }
  });

  testWidgets('Only an open sidebar shades its left pane', (tester) async {
    for (final active in [true, false]) {
      await tester.pumpWidget(
        Center(
          child: LeafIcon(LeafGlyph.sidebar, color: ink, active: active),
        ),
      );
      final shading = paints
        ..rect(
          rect: const Rect.fromLTRB(2.3, 3, 6, 15),
          color: ink.withValues(alpha: .28),
        );
      expect(find.byType(LeafIcon), active ? shading : isNot(shading));
    }
  });
}
