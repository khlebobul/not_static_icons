import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DisplayPortIcon extends DrawIconBase {
  const DisplayPortIcon({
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
      ..moveTo(2, 12.167)
      ..arcToPoint(const Offset(2.59, 13.588),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(2.708, 13.706)
      ..lineTo(4.296, 15.294),
    Path()
      ..moveTo(4.414, 15.412)
      ..arcToPoint(const Offset(5.834, 16),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(6, 16)
      ..lineTo(21, 16)
      ..arcToPoint(const Offset(22, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 9)
      ..arcToPoint(const Offset(21, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3, 8)
      ..arcToPoint(const Offset(2, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2, 12),
    Path()
      ..moveTo(7, 12)
      ..lineTo(17, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Connector pin retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .65 * pulse, 1);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
