import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lumaleaf_design/lumaleaf_design.dart';

void main() {
  test('light 与 dark 令牌都完整', () {
    for (final c in [InkColors.light, InkColors.dark]) {
      expect(c.canvas.a, 1.0);
      expect(c.page.a, 1.0);
      expect(c.text, isNot(c.canvas));
    }
  });

  test('字号阶梯单调递增', () {
    const sizes = [11.0, 12.0, 13.0, 14.0, 16.0, 20.0];
    expect(T.ui11.fontSize, sizes[0]);
    expect(T.ui20.fontSize, sizes[5]);
    expect(T.ui16.fontSize, greaterThan(T.ui14.fontSize!));
  });

  testWidgets('KeyCap 渲染不溢出', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DefaultTextStyle(
          style: TextStyle(decoration: TextDecoration.none),
          child: Center(
            child: KeyCap(label: 'Ctrl', c: InkColors.light),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
