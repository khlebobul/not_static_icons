import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListVideoIcon extends DrawIconBase {
  const ListVideoIcon({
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
      ..moveTo(21, 5)
      ..lineTo(3, 5),
    Path()
      ..moveTo(10, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(10, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(15, 12.003)
      ..arcToPoint(const Offset(16.517, 11.144),
          radius: const Radius.circular(1))
      ..lineTo(21.514, 14.141)
      ..arcToPoint(const Offset(21.514, 15.859),
          radius: const Radius.circular(1))
      ..lineTo(16.517, 18.856)
      ..arcToPoint(const Offset(15, 17.996), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Play button contracts toward its tip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(22, 15);
    canvas.scale(1 - .28 * pulse);
    canvas.translate(-22, -15);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
