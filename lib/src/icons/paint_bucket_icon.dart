import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaintBucketIcon extends DrawIconBase {
  const PaintBucketIcon({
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
      ..moveTo(11, 7)
      ..lineTo(6, 2),
    Path()
      ..moveTo(18.992, 12)
      ..lineTo(2.041, 12),
    Path()
      ..moveTo(21.145, 18.38)
      ..arcToPoint(const Offset(20, 16.5), radius: const Radius.circular(3.34))
      ..arcToPoint(const Offset(18.855, 18.38),
          radius: const Radius.circular(3.3))
      ..cubicTo(18.28, 18.84, 18, 19.4, 18, 19.975)
      ..arcToPoint(const Offset(20, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(22, 19.975),
          radius: const Radius.circular(2), clockwise: false)
      ..cubicTo(22, 19.395, 21.715, 18.845, 21.145, 18.38),
    Path()
      ..moveTo(8.5, 4.5)
      ..lineTo(10.648, 2.352)
      ..arcToPoint(const Offset(12.352, 2.352),
          radius: const Radius.circular(1.205))
      ..lineTo(19.648, 9.648)
      ..arcToPoint(const Offset(19.648, 11.352),
          radius: const Radius.circular(1.205))
      ..lineTo(12.056, 18.944)
      ..arcToPoint(const Offset(6.944, 18.944),
          radius: const Radius.circular(3.615))
      ..lineTo(3.056, 15.056)
      ..arcToPoint(const Offset(3.056, 9.944),
          radius: const Radius.circular(3.615))
      ..lineTo(5.67, 7.33),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Paint drop falls';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, 0.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
