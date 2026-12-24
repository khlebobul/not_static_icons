import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IceCreamBowlIcon extends DrawIconBase {
  const IceCreamBowlIcon({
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
      ..moveTo(12, 17)
      ..cubicTo(17, 17, 20, 14.31, 20, 11)
      ..lineTo(4, 11)
      ..cubicTo(4, 14.31, 7, 17, 12, 17)
      ..moveTo(8, 21)
      ..lineTo(16, 21)
      ..moveTo(12, 18)
      ..lineTo(12, 21)
      ..moveTo(5.14, 11)
      ..arcToPoint(const Offset(11.85, 11),
          radius: const Radius.circular(3.5), largeArc: true),
    Path()
      ..moveTo(12.14, 11)
      ..arcToPoint(const Offset(18.85, 11),
          radius: const Radius.circular(3.5), largeArc: true),
    Path()
      ..moveTo(15.5, 6.5)
      ..arcToPoint(const Offset(8.5, 6.5),
          radius: const Radius.circular(3.5), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Top scoop bobs above the bowl';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -1.2 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
