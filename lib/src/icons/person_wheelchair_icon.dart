import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonWheelchairIcon extends DrawIconBase {
  const PersonWheelchairIcon({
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
      ..moveTo(5, 13)
      ..arcToPoint(const Offset(13, 19),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(9, 11)
      ..lineTo(13, 11),
    Path()
      ..moveTo(9, 8)
      ..lineTo(9, 14)
      ..arcToPoint(const Offset(10, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15.256, 15)
      ..arcToPoint(const Offset(16.214, 15.713),
          radius: const Radius.circular(1))
      ..lineTo(17.286, 19.287)
      ..arcToPoint(const Offset(18.244, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 20),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 4), radius: 1)),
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
    canvas.drawPath(_paths[3], Paint()..color = paint.color);
    canvas.restore();
  }
}
