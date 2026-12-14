import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BoxDashedIcon extends DrawIconBase {
  const BoxDashedIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 15),
    Path()
      ..moveTo(12, 22)
      ..lineTo(12, 19),
    Path()
      ..moveTo(18.268, 18.732)
      ..lineTo(20, 17.732)
      ..arcToPoint(const Offset(21, 15.999),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 14),
    Path()
      ..moveTo(20.7, 7)
      ..lineTo(18, 8.552),
    Path()
      ..moveTo(21, 10)
      ..lineTo(21, 8)
      ..arcToPoint(const Offset(20, 6.27),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.268, 5.27),
    Path()
      ..moveTo(3, 10)
      ..lineTo(3, 8)
      ..arcToPoint(const Offset(4, 6.27), radius: const Radius.circular(2))
      ..lineTo(5.732, 5.27),
    Path()
      ..moveTo(3.3, 7)
      ..lineTo(6, 8.552),
    Path()
      ..moveTo(5.732, 18.732)
      ..lineTo(4, 17.732)
      ..arcToPoint(const Offset(3, 16), radius: const Radius.circular(2))
      ..lineTo(3, 14),
    Path()
      ..moveTo(9.268, 20.732)
      ..lineTo(11, 21.732)
      ..arcToPoint(const Offset(13, 21.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.732, 20.732),
    Path()
      ..moveTo(9.268, 3.27)
      ..lineTo(11, 2.27)
      ..arcToPoint(const Offset(13, 2.27), radius: const Radius.circular(2))
      ..lineTo(14.732, 3.27),
    Path()
      ..moveTo(9.468, 10.54)
      ..lineTo(12.001, 12.002)
      ..lineTo(14.534, 10.539),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dashed box contracts and opens';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.1;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.restore();
  }
}
