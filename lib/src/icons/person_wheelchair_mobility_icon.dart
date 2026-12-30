import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonWheelchairMobilityIcon extends DrawIconBase {
  const PersonWheelchairMobilityIcon({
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
      ..moveTo(13.76, 17.5)
      ..arcToPoint(const Offset(6.88, 11.5),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(18, 19)
      ..lineTo(18, 13.22)
      ..arcToPoint(const Offset(16.804, 12.24),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13, 13),
    Path()
      ..moveTo(4.24, 14.5)
      ..arcToPoint(const Offset(11.12, 20.5),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(5, 8)
      ..lineTo(7.527, 5.473)
      ..arcToPoint(const Offset(8.618, 5.258), radius: const Radius.circular(1))
      ..lineTo(13.42, 7.258)
      ..arcToPoint(const Offset(13.635, 8.011),
          radius: const Radius.circular(0.5))
      ..lineTo(11.14, 11.5),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 4), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chair rolls forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0.8 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[4], Paint()..color = paint.color);
    canvas.restore();
  }
}
