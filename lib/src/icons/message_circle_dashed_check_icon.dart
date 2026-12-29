import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleDashedCheckIcon extends DrawIconBase {
  const MessageCircleDashedCheckIcon({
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
      ..moveTo(10.1, 2.182)
      ..arcToPoint(const Offset(13.9, 2.182),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(13.9, 21.818)
      ..arcToPoint(const Offset(10.1, 21.818),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(17.609, 3.72)
      ..arcToPoint(const Offset(20.299, 6.42),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(2.182, 13.9)
      ..arcToPoint(const Offset(2.182, 10.1),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(20.28, 17.61)
      ..arcToPoint(const Offset(17.58, 20.3),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(21.818, 10.1)
      ..arcToPoint(const Offset(21.818, 13.9),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(3.721, 6.391)
      ..arcToPoint(const Offset(6.421, 3.701),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(6.163, 21.117)
      ..lineTo(3.257, 21.967)
      ..arcToPoint(const Offset(2.021, 20.798),
          radius: const Radius.circular(1))
      ..lineTo(2.986, 17.818),
    Path()
      ..moveTo(16, 9)
      ..lineTo(10.5, 14.5)
      ..lineTo(8, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark pops into place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.27 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
