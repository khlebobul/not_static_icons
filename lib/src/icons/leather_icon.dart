import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LeatherIcon extends DrawIconBase {
  const LeatherIcon({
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
      ..moveTo(17.924, 4.852)
      ..arcToPoint(const Offset(14.168, 2.982),
          radius: const Radius.circular(3))
      ..cubicTo(13.987, 2.46, 13.554, 2, 13.002, 2)
      ..lineTo(10.998, 2)
      ..cubicTo(10.446, 2, 10.013, 2.46, 9.832, 2.982)
      ..arcToPoint(const Offset(6.077, 4.853), radius: const Radius.circular(3))
      ..cubicTo(5.435, 4.643, 4.614, 4.771, 4.313, 5.375)
      ..lineTo(3.683, 6.635)
      ..cubicTo(3.437, 7.129, 3.645, 7.722, 4.079, 8.062)
      ..arcToPoint(const Offset(4.079, 15.937),
          radius: const Radius.circular(5))
      ..cubicTo(3.645, 16.277, 3.437, 16.871, 3.683, 17.364)
      ..lineTo(4.482, 18.962)
      ..cubicTo(4.791, 19.58, 5.634, 19.702, 6.256, 19.4)
      ..arcToPoint(const Offset(11.84, 21.879),
          radius: const Radius.circular(4))
      ..arcToPoint(const Offset(12.159, 21.879),
          radius: const Radius.circular(0.17), clockwise: false)
      ..arcToPoint(const Offset(17.745, 19.4), radius: const Radius.circular(4))
      ..cubicTo(18.366, 19.703, 19.209, 19.581, 19.518, 18.963)
      ..lineTo(20.318, 17.365)
      ..cubicTo(20.564, 16.872, 20.356, 16.278, 19.921, 15.938)
      ..arcToPoint(const Offset(19.921, 8.061),
          radius: const Radius.circular(5))
      ..cubicTo(20.356, 7.721, 20.564, 7.127, 20.317, 6.633)
      ..lineTo(19.687, 5.374)
      ..cubicTo(19.386, 4.771, 18.565, 4.643, 17.924, 4.852),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hide stretches across the middle';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.scale(1, 1 - 0.22 * pulse);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
