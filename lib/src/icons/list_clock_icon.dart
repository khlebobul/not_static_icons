import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListClockIcon extends DrawIconBase {
  const ListClockIcon({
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
      ..moveTo(17, 13.5)
      ..lineTo(17, 15.2)
      ..lineTo(18, 15.825),
    Path()
      ..moveTo(3, 12)
      ..lineTo(8.341, 12),
    Path()
      ..moveTo(3, 19)
      ..lineTo(8.462, 19),
    Path()
      ..moveTo(3, 5)
      ..lineTo(21, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 15), radius: 5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hands turn beside the list';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(17, 15);
    canvas.rotate(2 * pulse);
    canvas.translate(-17, -15);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
