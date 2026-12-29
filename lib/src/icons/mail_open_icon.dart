import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailOpenIcon extends DrawIconBase {
  const MailOpenIcon({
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

  static Path _flap(double y) => Path()
    ..moveTo(22, 10)
    ..lineTo(13.03, y)
    ..arcToPoint(Offset(10.97, y), radius: const Radius.circular(1.94))
    ..lineTo(2, 10);

  static final _paths = <Path>[
    Path()
      ..moveTo(21.2, 8.4)
      ..cubicTo(21.7, 8.78, 22, 9.37, 22, 10)
      ..lineTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2))
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(2, 20), radius: const Radius.circular(2))
      ..lineTo(2, 10)
      ..arcToPoint(const Offset(2.8, 8.4), radius: const Radius.circular(2))
      ..lineTo(10.8, 2.4)
      ..arcToPoint(const Offset(13.2, 2.4), radius: const Radius.circular(2))
      ..close(),
    _flap(15.7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Open flap folds inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_flap(15.7 - 3.5 * pulse), paint);
  }
}
