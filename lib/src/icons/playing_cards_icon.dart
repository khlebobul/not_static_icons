import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlayingCardsIcon extends DrawIconBase {
  const PlayingCardsIcon({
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
      ..moveTo(14.832, 8.445)
      ..arcToPoint(const Offset(13.243, 8.347),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.168, 11.445)
      ..arcToPoint(const Offset(11.168, 12.555),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13.168, 15.555)
      ..arcToPoint(const Offset(14.832, 15.555),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.832, 12.555)
      ..arcToPoint(const Offset(16.832, 11.445),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(7.18, 20.827)
      ..lineTo(2.18, 9.827)
      ..arcToPoint(const Offset(3.173, 7.18), radius: const Radius.circular(2))
      ..lineTo(7, 5.44),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(7, 2, 14, 20), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Suit pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.23 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
