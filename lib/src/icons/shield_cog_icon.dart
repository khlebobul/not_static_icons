import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldCogIcon extends DrawIconBase {
  const ShieldCogIcon({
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
      ..moveTo(10.929, 14.467)
      ..lineTo(10.546, 15.391),
    Path()
      ..moveTo(10.929, 8.923)
      ..lineTo(10.546, 8),
    Path()
      ..moveTo(13.225, 8.923)
      ..lineTo(13.608, 8),
    Path()
      ..moveTo(13.607, 15.391)
      ..lineTo(13.225, 14.467),
    Path()
      ..moveTo(14.849, 10.547)
      ..lineTo(15.772, 10.164),
    Path()
      ..moveTo(14.849, 12.843)
      ..lineTo(15.772, 13.226),
    Path()
      ..moveTo(20, 13)
      ..cubicTo(20, 18, 16.5, 20.5, 12.34, 21.95)
      ..arcToPoint(const Offset(11.67, 21.94), radius: const Radius.circular(1))
      ..cubicTo(7.5, 20.5, 4, 18, 4, 13)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(5, 5), radius: const Radius.circular(1))
      ..cubicTo(7, 5, 9.5, 3.8, 11.24, 2.28)
      ..arcToPoint(const Offset(12.76, 2.28),
          radius: const Radius.circular(1.17))
      ..cubicTo(14.51, 3.81, 17, 5, 19, 5)
      ..arcToPoint(const Offset(20, 6), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(9.305, 10.547)
      ..lineTo(8.382, 10.164),
    Path()
      ..moveTo(9.305, 12.843)
      ..lineTo(8.382, 13.226),
    Path()
      ..addOval(
          Rect.fromCircle(center: const Offset(12.077, 11.695), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12.077, 11.695);
    canvas.rotate(1.3 * pulse);
    canvas.translate(-12.077, -11.695);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.restore();
  }
}
