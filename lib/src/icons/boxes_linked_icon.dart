import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BoxesLinkedIcon extends DrawIconBase {
  const BoxesLinkedIcon({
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
      ..moveTo(14, 6)
      ..lineTo(16, 6)
      ..arcToPoint(const Offset(18, 8), radius: const Radius.circular(2))
      ..lineTo(18, 13),
    Path()
      ..moveTo(14.21, 15.202)
      ..lineTo(18, 17.4)
      ..lineTo(18, 22),
    Path()
      ..moveTo(14.796, 14.611)
      ..arcToPoint(const Offset(14, 15.995),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(14, 19.008)
      ..arcToPoint(const Offset(14.797, 20.392),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(17.197, 21.784)
      ..arcToPoint(const Offset(18.803, 21.784),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(21.203, 20.392)
      ..arcToPoint(const Offset(22, 19.008),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(22, 15.995)
      ..arcToPoint(const Offset(21.204, 14.611),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(18.804, 13.217)
      ..arcToPoint(const Offset(17.29, 13.166),
          radius: const Radius.circular(1.6), clockwise: false)
      ..close(),
    Path()
      ..moveTo(18, 17.4)
      ..lineTo(21.79, 15.202),
    Path()
      ..moveTo(2.21, 4.202)
      ..lineTo(6, 6.4)
      ..lineTo(6, 16)
      ..arcToPoint(const Offset(8, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 18),
    Path()
      ..moveTo(2.796, 3.611)
      ..arcToPoint(const Offset(2, 4.995),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(2, 8.008)
      ..arcToPoint(const Offset(2.797, 9.392),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(5.197, 10.784)
      ..arcToPoint(const Offset(6.803, 10.784),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(9.203, 9.392)
      ..arcToPoint(const Offset(10, 8.008),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(10, 4.995)
      ..arcToPoint(const Offset(9.204, 3.611),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(6.804, 2.217)
      ..arcToPoint(const Offset(5.29, 2.165),
          radius: const Radius.circular(1.6), clockwise: false)
      ..close(),
    Path()
      ..moveTo(6, 6.4)
      ..lineTo(9.79, 4.202),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Linked boxes shift diagonally';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(pulse * 0.65, pulse * -0.65);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
