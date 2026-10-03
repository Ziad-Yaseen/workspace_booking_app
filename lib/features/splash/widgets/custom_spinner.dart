import 'dart:math';
import 'package:flutter/material.dart';

class CustomSpinner extends StatefulWidget {
  final double size;

  const CustomSpinner({super.key, this.size = 36.0});

  @override
  State<CustomSpinner> createState() => _CustomSpinnerState(); // <-- fixed
}

class _CustomSpinnerState extends State<CustomSpinner> // <-- fixed
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: CustomPaint(
          painter: _SpinnerPainter(),
        ),
      ),
    );
  }
}

class _SpinnerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const strokeWidth = 4.0;
    final radius = size.width / 2 - strokeWidth / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // 1. Background track
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = const Color(0xFF14B8A6).withValues(alpha: 0.2);

    canvas.drawCircle(center, radius, trackPaint);

    // 2. Foreground arc with gradient
    const startAngle = -pi / 2; // 12 o'clock
    const sweepAngle = 1.5 * pi; // 270 degrees

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        startAngle: 0,
        endAngle: sweepAngle,
        colors: [
          Color(0x0014B8A6), // transparent tail
          Color(0xFF14B8A6), // solid head
        ],
        transform: GradientRotation(startAngle), // align gradient with the arc
      ).createShader(rect);

    canvas.drawArc(rect, startAngle, sweepAngle, false, arcPaint);

    // 3. White dot at the head
    final headAngle = startAngle + sweepAngle;
    final dot = Offset(
      center.dx + radius * cos(headAngle),
      center.dy + radius * sin(headAngle),
    );

    canvas.drawCircle(
      dot,
      strokeWidth * 0.9,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}