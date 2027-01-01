import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SoupIcon extends DrawIconBase {
  const SoupIcon({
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
      ..moveTo(11.248, 3)
      ..cubicTo(11.521, 3.1, 12.056, 3.53, 11.995, 4.36)
      ..cubicTo(11.945, 5.19, 11.057, 5.56, 11.006, 6.38)
      ..cubicTo(10.946, 7.16, 11.339, 7.62, 11.733, 8),
    Path()
      ..moveTo(16.252, 3)
      ..cubicTo(16.52, 3.1, 17.046, 3.53, 16.997, 4.36)
      ..cubicTo(16.937, 5.19, 16.074, 5.56, 16.004, 6.38)
      ..cubicTo(15.954, 7.16, 16.342, 7.62, 16.729, 8),
    Path()
      ..moveTo(19.5, 12)
      ..lineTo(22, 6),
    Path()
      ..moveTo(4, 12)
      ..arcToPoint(const Offset(3.01, 13.133),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(12, 21),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(20.99, 13.133),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(20, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(6.252, 3)
      ..cubicTo(6.52, 3.1, 7.046, 3.53, 6.997, 4.36)
      ..cubicTo(6.937, 5.19, 6.074, 5.56, 6.004, 6.38)
      ..cubicTo(5.954, 7.16, 6.342, 7.62, 6.739, 8),
    Path()
      ..moveTo(7, 21)
      ..lineTo(17, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Steam rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, -1.3 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
