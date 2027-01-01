import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpellCheck2Icon extends DrawIconBase {
  const SpellCheck2Icon({
    super.key,
    super.size,
    super.color,
    super.hoverColor,
    super.animationDuration,
    super.strokeWidth,
    super.reverseOnExit,
    super.enableTouchInteraction,
    super.infiniteLoop,
    super.onTap,
    super.interactive,
    super.controller,
  });

  static final _paths = <Path>[
    Path()
      ..moveTo(6, 16)
      ..lineTo(12, 4)
      ..lineTo(18, 16),
    Path()
      ..moveTo(8, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(4, 21)
      ..cubicTo(5.1, 21, 5.1, 20, 6.3, 20)
      ..cubicTo(7.5, 20, 7.4, 21, 8.6, 21)
      ..cubicTo(9.7, 21, 9.7, 20, 10.9, 20)
      ..cubicTo(12, 20, 12, 21, 13.2, 21)
      ..cubicTo(14.3, 21, 14.3, 20, 15.5, 20)
      ..cubicTo(16.6, 20, 16.6, 21, 17.8, 21)
      ..cubicTo(18.9, 21, 18.9, 20, 20.1, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Underline retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(4.0, 21.0);
    canvas.scale(1 - 0.45 * pulse, 1);
    canvas.translate(-4.0, -21.0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
