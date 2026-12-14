import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'tokens.dart';

/// 翻叶标志。应用使用 [BrandMark.onSurface]，品牌色独立于工具栏主题色。
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.size, required this.accent});

  BrandMark.onSurface({super.key, required this.size, required Color surface})
    : accent = surface.computeLuminance() < .35
          ? InkColors.dark.accent
          : InkColors.light.accent;

  final double size;
  final Color accent;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _LeafPainter(accent));
}

class _LeafPainter extends CustomPainter {
  const _LeafPainter(this.accent);

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 100, size.height / 100);
    final paint = Paint();
    final back = accent == InkColors.light.accent
        ? InkColors.light.solid
        : accent;
    // The 16 and 20 px cuts use negative space instead of a narrow highlight.
    if (size.shortestSide <= 20) {
      canvas.drawPath(
        Path()
          ..moveTo(5, 18)
          ..quadraticBezierTo(27, 18, 42, 30)
          ..quadraticBezierTo(26, 51, 28, 78)
          ..quadraticBezierTo(5, 60, 5, 18)
          ..close(),
        paint..color = back,
      );
      canvas.drawPath(
        Path()
          ..moveTo(36, 86)
          ..cubicTo(31, 42, 57, 14, 95, 6)
          ..cubicTo(95, 56, 82, 84, 46, 92)
          ..lineTo(76, 32)
          ..close(),
        paint..color = accent,
      );
    } else {
      canvas.drawPath(
        Path()
          ..moveTo(6, 18)
          ..cubicTo(21, 18, 34, 22, 44, 31)
          ..cubicTo(32, 45, 27, 63, 30, 80)
          ..cubicTo(12, 68, 6, 48, 6, 18)
          ..close(),
        paint..color = back,
      );
      canvas.drawPath(
        Path()
          ..moveTo(37, 86)
          ..cubicTo(31, 49, 50, 17, 94, 6)
          ..cubicTo(95, 53, 82, 83, 44, 93)
          ..lineTo(76, 31)
          ..close(),
        paint..color = accent,
      );
      final fold = accent == InkColors.dark.accent
          ? const Color(0xFFFFAD79)
          : accent == InkColors.light.accent
          ? const Color(0xFFFF9460)
          : Color.lerp(accent, Colors.white, .35)!;
      canvas.drawPath(
        Path()
          ..moveTo(37, 86)
          ..lineTo(76, 31)
          ..cubicTo(67, 57, 58, 77, 44, 93)
          ..close(),
        paint..color = fold,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LeafPainter oldDelegate) => oldDelegate.accent != accent;
}

/// 无底色图标按钮，交互态用主色浅底。
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.icon,
    required this.c,
    this.size = 28,
    this.iconSize = 16,
    this.active = false,
    this.enabled = true,
  });

  final IconData icon;
  final InkColors c;
  final double size;
  final double iconSize;
  final bool active;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: active ? c.accentSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: !enabled
            ? c.textTertiary.withValues(alpha: 0.5)
            : active
            ? c.accent
            : c.textSecondary,
      ),
    );
  }
}

/// 工具条文字按钮（适宽 / 整页 这类短标签）。
class ToolTextButton extends StatelessWidget {
  const ToolTextButton({
    super.key,
    required this.label,
    required this.c,
    this.active = false,
    this.mono = false,
  });

  final String label;
  final InkColors c;
  final bool active;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? c.accentSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: (mono ? T.numSm : T.ui12).copyWith(
          color: active ? c.accent : c.textSecondary,
          fontWeight: active ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}

/// 工具条里的 1px 竖分隔。
class VDivider extends StatelessWidget {
  const VDivider({super.key, required this.color, this.height = 18});

  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: color.withValues(alpha: 0.8),
    );
  }
}

/// 1px 横分隔。
class HDivider extends StatelessWidget {
  const HDivider({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: color);
  }
}

/// 键帽：用于展示快捷键。
class KeyCap extends StatelessWidget {
  const KeyCap({super.key, required this.label, required this.c});

  final String label;
  final InkColors c;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.chromeLine),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: c.chromeLine.withValues(alpha: 0.5),
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        label,
        style: T.numSm.copyWith(
          fontSize: 9,
          color: c.textSecondary,
          height: 1.1,
        ),
      ),
    );
  }
}

/// 虚线圆角描边，用于"把 PDF 拖到这里"。
class DashedRectPainter extends CustomPainter {
  DashedRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        final next = math.min(d + 6, metric.length);
        canvas.drawPath(metric.extractPath(d, next), paint);
        d = next + 5;
      }
    }
  }

  @override
  bool shouldRepaint(covariant DashedRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
