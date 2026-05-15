import 'package:flutter/material.dart';
import '../models/mood_entry.dart';
import '../painters/face_painter.dart';

class MoodButton extends StatefulWidget {
  final Mood mood;
  final VoidCallback onTap;

  const MoodButton({super.key, required this.mood, required this.onTap});

  @override
  State<MoodButton> createState() => _MoodButtonState();
}

class _MoodButtonState extends State<MoodButton> {
  bool _pressed = false;

  void _handleTap() {
    setState(() => _pressed = true);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) setState(() => _pressed = false);
    });
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final mood = widget.mood;

    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedScale(
        scale: _pressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: Container(
          width: 110,
          height: 130,
          decoration: BoxDecoration(
            color: mood.lightColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: mood.color.withValues(alpha: 0.4), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: mood.color.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 64,
                height: 64,
                child: CustomPaint(painter: FacePainter(mood: mood, faceColor: mood.color)),
              ),
              const SizedBox(height: 10),
              Text(
                mood.label,
                style: TextStyle(
                  color: mood.color.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
