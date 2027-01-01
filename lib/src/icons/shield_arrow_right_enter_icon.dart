import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldArrowRightEnterIcon extends DrawIconBase {
  const ShieldArrowRightEnterIcon({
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
      ..moveTo(4, 12)
      ..lineTo(12, 12),
    Path()
      ..moveTo(4, 8)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(5, 5), radius: const Radius.circular(1))
      ..cubicTo(7, 5, 9.5, 3.8, 11.24, 2.28)
      ..arcToPoint(const Offset(12.76, 2.28),
          radius: const Radius.circular(1.17))
      ..cubicTo(14.51, 3.81, 17, 5, 19, 5)
      ..arcToPoint(const Offset(20, 6), radius: const Radius.circular(1))
      ..lineTo(20, 13)
      ..cubicTo(20, 18, 16.5, 20.5, 12.34, 21.95)
      ..arcToPoint(const Offset(11.67, 21.94), radius: const Radius.circular(1))
      ..cubicTo(8.439, 20.824, 5.61, 19.072, 4.5, 16.013),
    Path()
      ..moveTo(9, 15)
      ..lineTo(12, 12)
      ..lineTo(9, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow enters shield';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(2.0 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
