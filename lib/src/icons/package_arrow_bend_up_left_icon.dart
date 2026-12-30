import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PackageArrowBendUpLeftIcon extends DrawIconBase {
  const PackageArrowBendUpLeftIcon({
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
      ..moveTo(12, 15.343)
      ..lineTo(12, 12)
      ..lineTo(20.71, 7),
    Path()
      ..moveTo(17, 22)
      ..lineTo(14, 19)
      ..lineTo(17, 16),
    Path()
      ..moveTo(21, 15)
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
      ..lineTo(11, 21.73),
    Path()
      ..moveTo(22, 22)
      ..lineTo(22, 21)
      ..arcToPoint(const Offset(20, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 19),
    Path()
      ..moveTo(3.29, 7)
      ..lineTo(12, 12),
    Path()
      ..moveTo(7.5, 4.27)
      ..lineTo(16.5, 9.42),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Return arrow slides left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(-pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
