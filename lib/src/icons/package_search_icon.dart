import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PackageSearchIcon extends DrawIconBase {
  const PackageSearchIcon({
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
      ..moveTo(20.27, 18.27)
      ..lineTo(22, 20),
    Path()
      ..moveTo(21, 10.498)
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
      ..lineTo(13.98, 21.171),
    Path()
      ..moveTo(3.29, 7)
      ..lineTo(12, 12)
      ..lineTo(20.71, 7),
    Path()
      ..moveTo(7.5, 4.27)
      ..lineTo(16.497, 9.418),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(18.5, 16.5), radius: 2.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Magnifier scans left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(-pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
