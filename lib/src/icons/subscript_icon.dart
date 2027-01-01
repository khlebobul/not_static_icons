import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SubscriptIcon extends DrawIconBase {
  const SubscriptIcon({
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
      ..moveTo(4, 5)
      ..lineTo(12, 13),
    Path()
      ..moveTo(12, 5)
      ..lineTo(4, 13),
    Path()
      ..moveTo(20, 19)
      ..lineTo(16, 19)
      ..cubicTo(16, 17.5, 16.44, 17, 17.5, 16.5)
      ..cubicTo(18.56, 16, 20, 15.33, 20, 14)
      ..cubicTo(20, 13.53, 19.83, 13.07, 19.52, 12.71)
      ..arcToPoint(const Offset(16.9, 12.27),
          radius: const Radius.circular(2.11), clockwise: false)
      ..cubicTo(16.48, 12.51, 16.16, 12.89, 16, 13.34),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Index rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -2.0 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
