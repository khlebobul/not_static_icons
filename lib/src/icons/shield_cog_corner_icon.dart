import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldCogCornerIcon extends DrawIconBase {
  const ShieldCogCornerIcon({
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
      ..moveTo(11, 22)
      ..cubicTo(7.194, 20.55, 4, 18.034, 4, 13)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(5, 5), radius: const Radius.circular(1))
      ..cubicTo(7, 5, 9.5, 3.8, 11.24, 2.28)
      ..arcToPoint(const Offset(12.76, 2.28),
          radius: const Radius.circular(1.17))
      ..cubicTo(14.51, 3.81, 17, 5, 19, 5)
      ..arcToPoint(const Offset(20, 6), radius: const Radius.circular(1))
      ..lineTo(20, 10),
    Path()
      ..moveTo(14.923, 16.547)
      ..lineTo(14, 16.164),
    Path()
      ..moveTo(14.923, 18.843)
      ..lineTo(14, 19.226),
    Path()
      ..moveTo(16.547, 14.923)
      ..lineTo(16.164, 14),
    Path()
      ..moveTo(16.547, 20.467)
      ..lineTo(16.164, 21.391),
    Path()
      ..moveTo(18.843, 14.923)
      ..lineTo(19.226, 14),
    Path()
      ..moveTo(19.225, 21.391)
      ..lineTo(18.843, 20.467),
    Path()
      ..moveTo(20.467, 16.547)
      ..lineTo(21.39, 16.164),
    Path()
      ..moveTo(20.467, 18.843)
      ..lineTo(21.39, 19.226),
    Path()
      ..addOval(
          Rect.fromCircle(center: const Offset(17.695, 17.695), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(17.695, 17.695);
    canvas.rotate(0.9 * pulse);
    canvas.translate(-17.695, -17.695);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.restore();
  }
}
