import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class OptionIcon extends DrawIconBase {
  const OptionIcon({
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
      ..moveTo(14, 3)
      ..lineTo(21, 3),
    Path()
      ..moveTo(3, 3)
      ..lineTo(8.28, 3)
      ..arcToPoint(const Offset(9.228, 3.684), radius: const Radius.circular(1))
      ..lineTo(14.772, 20.316)
      ..arcToPoint(const Offset(15.721, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Top bar slides left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-2 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
