import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SplinePointerIcon extends DrawIconBase {
  const SplinePointerIcon({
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
      ..moveTo(12.034, 12.681)
      ..arcToPoint(const Offset(12.681, 12.034),
          radius: const Radius.circular(0.498))
      ..lineTo(21.681, 15.534)
      ..arcToPoint(const Offset(21.648, 16.477),
          radius: const Radius.circular(0.5))
      ..lineTo(18.204, 17.545)
      ..arcToPoint(const Offset(17.544, 18.205),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.477, 21.648)
      ..arcToPoint(const Offset(15.534, 21.681),
          radius: const Radius.circular(0.5))
      ..close(),
    Path()
      ..moveTo(5, 17)
      ..arcToPoint(const Offset(17, 5), radius: const Radius.circular(12)),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 5), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 19), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pointer moves upward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-1.5 * pulse, -1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
