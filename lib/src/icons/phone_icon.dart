import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PhoneIcon extends DrawIconBase {
  const PhoneIcon({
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
      ..moveTo(13.832, 16.568)
      ..arcToPoint(const Offset(15.045, 16.265),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15.4, 15.8)
      ..arcToPoint(const Offset(17, 15), radius: const Radius.circular(2))
      ..lineTo(20, 15)
      ..arcToPoint(const Offset(22, 17), radius: const Radius.circular(2))
      ..lineTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(2, 4), radius: const Radius.circular(18))
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(7, 2)
      ..arcToPoint(const Offset(9, 4), radius: const Radius.circular(2))
      ..lineTo(9, 7)
      ..arcToPoint(const Offset(8.2, 8.6), radius: const Radius.circular(2))
      ..lineTo(7.732, 8.951)
      ..arcToPoint(const Offset(7.44, 10.184),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(13.832, 16.568),
          radius: const Radius.circular(14), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Handset rings';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.06 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
