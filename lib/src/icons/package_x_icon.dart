import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PackageXIcon extends DrawIconBase {
  const PackageXIcon({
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
      ..lineTo(12, 12),
    Path()
      ..moveTo(16.5, 14.5)
      ..lineTo(21.5, 19.5),
    Path()
      ..moveTo(16.5, 19.5)
      ..lineTo(21.5, 14.5),
    Path()
      ..moveTo(21, 10.5)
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
      ..arcToPoint(const Offset(4, 17.729),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 21.729)
      ..arcToPoint(const Offset(13, 21.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.13, 21.656),
    Path()
      ..moveTo(3.29, 7)
      ..lineTo(12, 12)
      ..lineTo(20.71, 7),
    Path()
      ..moveTo(7.5, 4.27)
      ..lineTo(16.497, 9.418),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross twists';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(19, 17);
    canvas.rotate(0.6 * pulse);
    canvas.translate(-19, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
