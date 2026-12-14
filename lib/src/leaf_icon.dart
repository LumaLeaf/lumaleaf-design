import 'package:flutter/widgets.dart';

enum LeafGlyph {
  sidebar,
  hand,
  width,
  whole,
  single,
  flow,
  tiles,
  outline,
  bookmark,
  repair,
}

/// An 18-unit Graphite glyph. Its enclosing control supplies the action label.
class LeafIcon extends StatelessWidget {
  const LeafIcon(
    this.glyph, {
    super.key,
    this.size,
    this.color,
    this.active = false,
  });

  final LeafGlyph glyph;
  final double? size;
  final Color? color;

  /// Fills the bookmark or shades the open pane in the sidebar glyph.
  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final ink = color ?? theme.color!;
    final opacity = theme.opacity ?? 1;
    return CustomPaint(
      size: Size.square(size ?? theme.size!),
      painter: _GlyphPainter(
        glyph,
        opacity == 1 ? ink : ink.withValues(alpha: ink.a * opacity),
        active,
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter(this.glyph, this.color, this.active);

  final LeafGlyph glyph;
  final Color color;
  final bool active;

  // Use a common coordinate grid for the folded leaf contours.
  // Scale the canvas so repeated paints never mutate the shared paths.
  static final _paths = <LeafGlyph, Path>{
    LeafGlyph.sidebar: Path()
      ..moveTo(3.25, 2.75)
      ..lineTo(14.75, 2.75)
      ..quadraticBezierTo(16, 2.75, 16, 4)
      ..lineTo(16, 14)
      ..quadraticBezierTo(16, 15.25, 14.75, 15.25)
      ..lineTo(3.25, 15.25)
      ..quadraticBezierTo(2, 15.25, 2, 14)
      ..lineTo(2, 4)
      ..quadraticBezierTo(2, 2.75, 3.25, 2.75)
      ..close()
      ..moveTo(6.5, 3)
      ..lineTo(6.5, 15),
    LeafGlyph.hand: Path()
      ..moveTo(6, 9)
      ..lineTo(6, 3.9)
      ..arcToPoint(const Offset(8.56, 3.9), radius: const Radius.circular(1.28))
      ..lineTo(8.56, 7.5)
      ..lineTo(8.56, 2.5)
      ..arcToPoint(
        const Offset(11.12, 2.5),
        radius: const Radius.circular(1.28),
      )
      ..lineTo(11.12, 7.5)
      ..lineTo(11.12, 3.7)
      ..arcToPoint(
        const Offset(13.62, 3.7),
        radius: const Radius.circular(1.25),
      )
      ..lineTo(13.62, 8.4)
      ..lineTo(13.62, 6.1)
      ..arcToPoint(
        const Offset(15.98, 6.1),
        radius: const Radius.circular(1.18),
      )
      ..lineTo(15.98, 10.6)
      ..cubicTo(15.98, 14, 13.8, 16, 10.6, 16)
      ..lineTo(10, 16)
      ..cubicTo(7.82, 16, 6.72, 15.16, 5.45, 13.5)
      ..lineTo(2.2, 9.14)
      ..cubicTo(1.04, 7.48, 2.79, 6.1, 4.17, 7.28)
      ..close(),
    LeafGlyph.width: Path()
      ..moveTo(2, 3)
      ..lineTo(2, 15)
      ..moveTo(16, 3)
      ..lineTo(16, 15)
      ..moveTo(4.5, 9)
      ..lineTo(13.5, 9)
      ..moveTo(7, 6.5)
      ..lineTo(4.5, 9)
      ..lineTo(7, 11.5)
      ..moveTo(11, 6.5)
      ..lineTo(13.5, 9)
      ..lineTo(11, 11.5),
    LeafGlyph.whole: Path()
      ..moveTo(5, 2)
      ..lineTo(2, 2)
      ..lineTo(2, 5)
      ..moveTo(13, 2)
      ..lineTo(16, 2)
      ..lineTo(16, 5)
      ..moveTo(2, 13)
      ..lineTo(2, 16)
      ..lineTo(5, 16)
      ..moveTo(16, 13)
      ..lineTo(16, 16)
      ..lineTo(13, 16)
      ..addRect(const Rect.fromLTRB(6, 4.5, 12, 13.5)),
    LeafGlyph.single: Path()
      ..moveTo(4, 2)
      ..lineTo(11, 2)
      ..lineTo(14, 5)
      ..lineTo(14, 16)
      ..lineTo(4, 16)
      ..close()
      ..moveTo(10.5, 2.5)
      ..lineTo(10.5, 5.5)
      ..lineTo(13.5, 5.5),
    LeafGlyph.flow: Path()
      ..moveTo(4, 1.25)
      ..lineTo(4, 3)
      ..lineTo(14, 3)
      ..lineTo(14, 1.25)
      ..addRect(const Rect.fromLTRB(4, 6, 14, 12))
      ..moveTo(4, 16.75)
      ..lineTo(4, 15)
      ..lineTo(14, 15)
      ..lineTo(14, 16.75),
    LeafGlyph.tiles: Path()
      ..addRect(const Rect.fromLTRB(2.5, 2, 7, 7.5))
      ..addRect(const Rect.fromLTRB(11, 2, 15.5, 7.5))
      ..addRect(const Rect.fromLTRB(2.5, 10.5, 7, 16))
      ..addRect(const Rect.fromLTRB(11, 10.5, 15.5, 16)),
    LeafGlyph.outline: Path()
      ..moveTo(2.5, 4)
      ..lineTo(3.5, 4)
      ..moveTo(7, 4)
      ..lineTo(15.5, 4)
      ..moveTo(2.5, 9)
      ..lineTo(3.5, 9)
      ..moveTo(7, 9)
      ..lineTo(13, 9)
      ..moveTo(2.5, 14)
      ..lineTo(3.5, 14)
      ..moveTo(7, 14)
      ..lineTo(15.5, 14),
    LeafGlyph.bookmark: Path()
      ..moveTo(4, 3.5)
      ..quadraticBezierTo(4, 2, 5.5, 2)
      ..lineTo(12.5, 2)
      ..quadraticBezierTo(14, 2, 14, 3.5)
      ..lineTo(14, 16)
      ..lineTo(9, 12.5)
      ..lineTo(4, 16)
      ..close(),
    LeafGlyph.repair: Path()
      ..moveTo(8, 16)
      ..lineTo(3, 16)
      ..lineTo(3, 2)
      ..lineTo(11, 2)
      ..lineTo(14, 5)
      ..lineTo(14, 7)
      ..moveTo(10, 2.5)
      ..lineTo(10, 6)
      ..lineTo(13.5, 6)
      ..moveTo(9, 12.5)
      ..lineTo(11.5, 15)
      ..lineTo(16, 10),
  };

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    if (side <= 0) return;
    canvas.save();
    canvas.translate((size.width - side) / 2, (size.height - side) / 2);
    canvas.scale(side / 18);
    final path = _paths[glyph]!;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = glyph == LeafGlyph.hand ? 1.3 : 1.45;
    if (glyph == LeafGlyph.bookmark && active) {
      canvas.drawPath(path, Paint()..color = color);
    }
    canvas.drawPath(path, stroke);
    if (glyph == LeafGlyph.sidebar && active) {
      canvas.drawRect(
        const Rect.fromLTRB(2.3, 3, 6, 15),
        Paint()..color = color.withValues(alpha: color.a * .28),
      );
    }
    if (glyph == LeafGlyph.bookmark && !active && side >= 30) {
      canvas.drawLine(const Offset(7, 5), const Offset(11, 5), stroke);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GlyphPainter oldDelegate) =>
      oldDelegate.glyph != glyph ||
      oldDelegate.color != color ||
      oldDelegate.active != active;
}
