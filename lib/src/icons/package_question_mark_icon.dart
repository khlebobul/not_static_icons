import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PackageQuestionMarkIcon extends DrawIconBase {
  const PackageQuestionMarkIcon({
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
      ..moveTo(12, 22)
      ..lineTo(12, 12)
      ..lineTo(20.71, 7),
    Path()
      ..moveTo(21, 10.342)
      ..lineTo(21, 8)
      ..arcToPoint(const Offset(20, 6.27),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13, 2.27)
      ..arcToPoint(const Offset(11, 2.27),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 6.27)
      ..arcToPoint(const Offset(3, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 16)
      ..arcToPoint(const Offset(4, 17.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 21.73)
      ..arcToPoint(const Offset(13, 21.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15.33, 20.398),
    Path()
      ..moveTo(3.29, 7)
      ..lineTo(12, 12),
    Path()
      ..moveTo(7.5, 4.27)
      ..lineTo(16.5, 9.42),
    Path()
      ..moveTo(19, 18.5)
      ..cubicTo(19.5, 17.5, 21, 17.5, 21, 16)
      ..arcToPoint(const Offset(19, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(17, 15),
          radius: const Radius.circular(2.5), clockwise: false),
    Path()
      ..moveTo(19, 22)
      ..lineTo(19.01, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Question mark tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(19, 18);
    canvas.rotate(0.16 * pulse);
    canvas.translate(-19, -18);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
