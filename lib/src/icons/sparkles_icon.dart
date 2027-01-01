import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SparklesIcon extends DrawIconBase {
  const SparklesIcon({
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
      ..moveTo(11.017, 2.814)
      ..arcToPoint(const Offset(12.983, 2.814),
          radius: const Radius.circular(1))
      ..lineTo(14.034, 8.372)
      ..arcToPoint(const Offset(15.628, 9.966),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.186, 11.017)
      ..arcToPoint(const Offset(21.186, 12.983),
          radius: const Radius.circular(1))
      ..lineTo(15.628, 14.034)
      ..arcToPoint(const Offset(14.034, 15.628),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.983, 21.186)
      ..arcToPoint(const Offset(11.017, 21.186),
          radius: const Radius.circular(1))
      ..lineTo(9.966, 15.628)
      ..arcToPoint(const Offset(8.372, 14.034),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.814, 12.983)
      ..arcToPoint(const Offset(2.814, 11.017),
          radius: const Radius.circular(1))
      ..lineTo(8.372, 9.966)
      ..arcToPoint(const Offset(9.966, 8.372),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(20, 2)
      ..lineTo(20, 6),
    Path()
      ..moveTo(22, 4)
      ..lineTo(18, 4),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 20), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sparkles pulse';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.22 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
