import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FaucetIcon extends DrawIconBase {
  const FaucetIcon({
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
      ..moveTo(10.083, 5.428)
      ..lineTo(5.57, 4.083)
      ..arcToPoint(const Offset(5.571, 7.917),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(10.083, 6.572),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 11),
    Path()
      ..moveTo(13.917, 5.428)
      ..lineTo(18.428, 4.083)
      ..arcToPoint(const Offset(18.428, 7.917),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(13.918, 6.572),
    Path()
      ..moveTo(18, 17)
      ..lineTo(18, 12.994),
    Path()
      ..moveTo(22, 11)
      ..lineTo(22, 19),
    Path()
      ..moveTo(22, 12)
      ..lineTo(19, 12)
      ..arcToPoint(const Offset(18, 12.994),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15.461, 12.994)
      ..arcToPoint(const Offset(8.546, 12.982),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(7, 13)
      ..arcToPoint(const Offset(2, 18),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(2, 19)
      ..arcToPoint(const Offset(3, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5, 20)
      ..arcToPoint(const Offset(6, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 18)
      ..arcToPoint(const Offset(6.995, 17), radius: const Radius.circular(1))
      ..lineTo(8.547, 17.018)
      ..arcToPoint(const Offset(15.454, 17.018),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(18, 17)
      ..arcToPoint(const Offset(19, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 18),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 6), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Faucet handle turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 6);
    canvas.rotate(pulse * 0.22);
    canvas.translate(-12, -6);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
