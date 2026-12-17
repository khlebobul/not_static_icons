import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeartXIcon extends DrawIconBase {
  const HeartXIcon({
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
      ..moveTo(15.5, 12.5)
      ..lineTo(20.5, 17.5),
    Path()
      ..moveTo(20.5, 12.5)
      ..lineTo(15.5, 17.5),
    Path()
      ..moveTo(21.955, 8.774)
      ..arcToPoint(const Offset(12.409, 5.824),
          radius: const Radius.circular(5.5), clockwise: false)
      ..arcToPoint(const Offset(11.591, 5.824),
          radius: const Radius.circular(0.6))
      ..arcToPoint(const Offset(2, 9.5),
          radius: const Radius.circular(5.5), clockwise: false)
      ..cubicTo(2, 11.8, 3.5, 13.5, 5, 15)
      ..lineTo(10.508, 20.332)
      ..arcToPoint(const Offset(13.078, 20.684),
          radius: const Radius.circular(2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross twists';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(18, 15);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -15);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
