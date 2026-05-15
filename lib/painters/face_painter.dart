import 'package:flutter/material.dart';
import '../models/mood_entry.dart';

class FacePainter extends CustomPainter {
  final Mood mood;
  final Color faceColor;

  FacePainter({required this.mood, required this.faceColor});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = size.width * 0.45;

    final facePaint = Paint()..color = faceColor;
    final outlinePaint = Paint()
      ..color = faceColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final featurePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.07;
    final eyePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.95)
      ..style = PaintingStyle.fill;

    // face circle
    canvas.drawCircle(Offset(cx, cy), radius, facePaint);
    canvas.drawCircle(Offset(cx, cy), radius, outlinePaint);

    _drawEyes(canvas, size, cx, cy, eyePaint, featurePaint);
    _drawEyebrows(canvas, size, cx, cy, featurePaint);
    _drawMouth(canvas, size, cx, cy, featurePaint);
  }

  void _drawEyes(Canvas canvas, Size size, double cx, double cy, Paint fill, Paint stroke) {
    final eyeY = cy - size.height * 0.08;
    final eyeOffsetX = size.width * 0.15;
    final eyeRadius = size.width * 0.065;

    if (mood == Mood.sad) {
      // droopy eyes — slightly closed arcs
      final arcRect = Rect.fromCenter(center: Offset(cx - eyeOffsetX, eyeY), width: eyeRadius * 2, height: eyeRadius * 1.6);
      canvas.drawArc(arcRect, 0, 3.14, true, fill);
      final arcRect2 = Rect.fromCenter(center: Offset(cx + eyeOffsetX, eyeY), width: eyeRadius * 2, height: eyeRadius * 1.6);
      canvas.drawArc(arcRect2, 0, 3.14, true, fill);
    } else {
      canvas.drawCircle(Offset(cx - eyeOffsetX, eyeY), eyeRadius, fill);
      canvas.drawCircle(Offset(cx + eyeOffsetX, eyeY), eyeRadius, fill);
    }
  }

  void _drawEyebrows(Canvas canvas, Size size, double cx, double cy, Paint paint) {
    final browY = cy - size.height * 0.22;
    final browOffsetX = size.width * 0.12;
    final browWidth = size.width * 0.13;
    final browPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.055;

    switch (mood) {
      case Mood.happy:
        // raised, slight outward arch
        _drawBrow(canvas, Offset(cx - browOffsetX - browWidth, browY - size.height * 0.03),
            Offset(cx - browOffsetX + browWidth, browY), browPaint);
        _drawBrow(canvas, Offset(cx + browOffsetX - browWidth, browY),
            Offset(cx + browOffsetX + browWidth, browY - size.height * 0.03), browPaint);
        break;
      case Mood.neutral:
        // flat
        _drawBrow(canvas, Offset(cx - browOffsetX - browWidth, browY),
            Offset(cx - browOffsetX + browWidth, browY), browPaint);
        _drawBrow(canvas, Offset(cx + browOffsetX - browWidth, browY),
            Offset(cx + browOffsetX + browWidth, browY), browPaint);
        break;
      case Mood.sad:
        // tilted inward-down
        _drawBrow(canvas, Offset(cx - browOffsetX - browWidth, browY),
            Offset(cx - browOffsetX + browWidth, browY - size.height * 0.04), browPaint);
        _drawBrow(canvas, Offset(cx + browOffsetX - browWidth, browY - size.height * 0.04),
            Offset(cx + browOffsetX + browWidth, browY), browPaint);
        break;
    }
  }

  void _drawBrow(Canvas canvas, Offset start, Offset end, Paint paint) {
    canvas.drawLine(start, end, paint);
  }

  void _drawMouth(Canvas canvas, Size size, double cx, double cy, Paint paint) {
    final mouthY = cy + size.height * 0.14;
    final mouthWidth = size.width * 0.28;
    final mouthPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.07;

    final rect = Rect.fromCenter(
      center: Offset(cx, mouthY),
      width: mouthWidth * 2,
      height: size.height * 0.22,
    );

    switch (mood) {
      case Mood.happy:
        canvas.drawArc(rect, 0, 3.14159, false, mouthPaint);
        break;
      case Mood.neutral:
        canvas.drawLine(
          Offset(cx - mouthWidth, mouthY),
          Offset(cx + mouthWidth, mouthY),
          mouthPaint,
        );
        break;
      case Mood.sad:
        canvas.drawArc(rect, 3.14159, 3.14159, false, mouthPaint);
        break;
    }
  }

  @override
  bool shouldRepaint(FacePainter oldDelegate) {
    return oldDelegate.mood != mood || oldDelegate.faceColor != faceColor;
  }
}
