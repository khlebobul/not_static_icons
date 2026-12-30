import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NotepadTextDashedIcon extends DrawIconBase {
  const NotepadTextDashedIcon({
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
      ..moveTo(8, 2)
      ..lineTo(8, 6),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 6),
    Path()
      ..moveTo(16, 2)
      ..lineTo(16, 6),
    Path()
      ..moveTo(16, 4)
      ..lineTo(18, 4)
      ..arcToPoint(const Offset(20, 6), radius: const Radius.circular(2))
      ..lineTo(20, 8),
    Path()
      ..moveTo(20, 12)
      ..lineTo(20, 14),
    Path()
      ..moveTo(20, 18)
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(18, 22), radius: const Radius.circular(2))
      ..lineTo(17, 22),
    Path()
      ..moveTo(13, 22)
      ..lineTo(11, 22),
    Path()
      ..moveTo(7, 22)
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(2))
      ..lineTo(4, 18),
    Path()
      ..moveTo(4, 14)
      ..lineTo(4, 12),
    Path()
      ..moveTo(4, 8)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(6, 4), radius: const Radius.circular(2))
      ..lineTo(8, 4),
    Path()
      ..moveTo(8, 10)
      ..lineTo(14, 10),
    Path()
      ..moveTo(8, 14)
      ..lineTo(16, 14),
    Path()
      ..moveTo(8, 18)
      ..lineTo(13, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Text shifts to the right';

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
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(1.5 * pulse, 0);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.drawPath(_paths[12], paint);
    canvas.restore();
  }
}
