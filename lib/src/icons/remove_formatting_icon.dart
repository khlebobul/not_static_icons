import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RemoveFormattingIcon extends DrawIconBase {
  const RemoveFormattingIcon({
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
      ..moveTo(4, 7)
      ..lineTo(4, 4)
      ..lineTo(20, 4)
      ..lineTo(20, 7),
    Path()
      ..moveTo(5, 20)
      ..lineTo(11, 20),
    Path()
      ..moveTo(13, 4)
      ..lineTo(8, 20),
    Path()
      ..moveTo(15, 15)
      ..lineTo(20, 20),
    Path()
      ..moveTo(20, 15)
      ..lineTo(15, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross twists';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(17.5, 17.5);
    canvas.rotate(0.75 * pulse);
    canvas.translate(-17.5, -17.5);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
