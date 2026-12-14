import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CreditCardReaderIcon extends DrawIconBase {
  const CreditCardReaderIcon({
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
      ..moveTo(15, 16)
      ..lineTo(15, 17),
    Path()
      ..moveTo(16.963, 7.734)
      ..arcToPoint(const Offset(15.999, 7),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8.003, 7)
      ..arcToPoint(const Offset(7.039, 7.734),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4.073, 18.467)
      ..arcToPoint(const Offset(6, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 21)
      ..arcToPoint(const Offset(19.927, 18.468),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(2.678, 8.5)
      ..arcToPoint(const Offset(2, 7), radius: const Radius.circular(2))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(4, 3), radius: const Radius.circular(2))
      ..lineTo(20, 3)
      ..arcToPoint(const Offset(22, 5), radius: const Radius.circular(2))
      ..lineTo(22, 7)
      ..arcToPoint(const Offset(21.324, 8.499),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(9, 21)
      ..lineTo(11, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Card lifts from the reader';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.75);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
