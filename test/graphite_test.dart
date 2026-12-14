import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lumaleaf_design/lumaleaf_design.dart';

void main() {
  test(
    'Each palette supports white button labels and leaves paper neutral',
    () {
      for (final palette in InkPalette.values) {
        for (final dark in [false, true]) {
          final colors = InkColors.graphite(isDark: dark, palette: palette);
          expect(colors.accent, palette.accent(dark));
          expect(colors.page, Colors.white);
          expect(
            1.05 / (colors.solid.computeLuminance() + .05),
            greaterThanOrEqualTo(4.5),
          );
        }
      }
    },
  );

  testWidgets('Fold mark follows available sizes', (tester) async {
    for (final size in [16.0, 20.0, 22.0, 27.0, 33.0, 48.0]) {
      await tester.pumpWidget(
        Center(
          child: BrandMark(size: size, accent: InkColors.light.accent),
        ),
      );
      expect(tester.getSize(find.byType(BrandMark)), Size.square(size));
    }
  });

  test('The brand stays orange across all six reader palettes', () {
    for (final palette in InkPalette.values) {
      for (final dark in [false, true]) {
        final colors = InkColors.graphite(isDark: dark, palette: palette);
        for (final surface in [colors.surface, colors.chrome]) {
          final mark = BrandMark.onSurface(size: 27, surface: surface);
          expect(mark.accent, InkPalette.graphite.accent(dark));
        }
      }
    }
  });
}
