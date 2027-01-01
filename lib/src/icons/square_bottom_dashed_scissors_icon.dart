import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareBottomDashedScissorsIcon extends DrawIconBase {
  const SquareBottomDashedScissorsIcon({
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
      ..moveTo(14, 21)
      ..lineTo(15, 21),
    Path()
      ..moveTo(17, 17)
      ..lineTo(14.82, 14.82),
    Path()
      ..moveTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2)),
    Path()
      ..moveTo(9, 21)
      ..lineTo(10, 21),
    Path()
      ..moveTo(9.56, 14.44)
      ..lineTo(17, 7),
    Path()
      ..moveTo(9.56, 9.56)
      ..lineTo(12, 12),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(8.5, 15.5), radius: 1.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(8.5, 8.5), radius: 1.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Scissors slide right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(1.7 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
