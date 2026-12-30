import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PackagePenIcon extends DrawIconBase {
  const PackagePenIcon({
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
      ..moveTo(12, 14.34)
      ..lineTo(12, 12)
      ..lineTo(20.71, 7),
    Path()
      ..moveTo(16.511, 21.141)
      ..arcToPoint(const Offset(17.365, 20.635),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.378, 16.626)
      ..arcToPoint(const Offset(18.374, 13.622),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..lineTo(14.364, 17.634)
      ..arcToPoint(const Offset(13.858, 18.488),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.021, 21.358)
      ..arcToPoint(const Offset(13.62, 21.984),
          radius: const Radius.circular(0.5), clockwise: false)
      ..close(),
    Path()
      ..moveTo(21, 9.114)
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
      ..lineTo(9.087, 20.637),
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
  String get animationDescription => 'Pen moves along the box';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(-0.8 * pulse, -0.8 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
