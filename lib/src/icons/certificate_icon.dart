import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CertificateIcon extends DrawIconBase {
  const CertificateIcon({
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
      ..moveTo(12, 10)
      ..lineTo(6, 10),
    Path()
      ..moveTo(20.69, 15.479)
      ..lineTo(21.98, 20.359)
      ..arcToPoint(const Offset(21.282, 20.95),
          radius: const Radius.circular(0.5))
      ..lineTo(19.439, 20.101)
      ..arcToPoint(const Offset(18.56, 20.102),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.714, 20.952)
      ..arcToPoint(const Offset(16.022, 20.359),
          radius: const Radius.circular(0.5))
      ..lineTo(17.312, 15.479),
    Path()
      ..moveTo(22, 6.675)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 20),
    Path()
      ..moveTo(6, 14)
      ..lineTo(10, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 13), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Seal pulses on the certificate';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(19, 13);
    final scale = 1 + pulse * 0.13;
    canvas.scale(scale);
    canvas.translate(-19, -13);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
