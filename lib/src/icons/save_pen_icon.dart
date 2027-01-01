import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SavePenIcon extends DrawIconBase {
  const SavePenIcon({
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
      ..moveTo(13.33, 13)
      ..lineTo(8, 13)
      ..arcToPoint(const Offset(7, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 21),
    Path()
      ..moveTo(14.363, 17.634)
      ..arcToPoint(const Offset(13.857, 18.488),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.02, 21.358)
      ..arcToPoint(const Offset(13.64, 21.978),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(16.51, 21.141)
      ..arcToPoint(const Offset(17.364, 20.635),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.377, 16.626)
      ..arcToPoint(const Offset(18.373, 13.622),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..close(),
    Path()
      ..moveTo(7, 3)
      ..lineTo(7, 7)
      ..arcToPoint(const Offset(8, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15, 8),
    Path()
      ..moveTo(9, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(15.2, 3)
      ..arcToPoint(const Offset(16.6, 3.6), radius: const Radius.circular(2))
      ..lineTo(20.4, 7.4)
      ..arcToPoint(const Offset(21, 8.8), radius: const Radius.circular(2))
      ..lineTo(21, 9.1),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pen traces a stroke';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-0.8 * pulse, -0.8 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
