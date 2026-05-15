import 'package:flutter/material.dart';
import '../models/mood_entry.dart';
import '../painters/face_painter.dart';

class TimelineCard extends StatefulWidget {
  final MoodEntry entry;

  const TimelineCard({super.key, required this.entry});

  @override
  State<TimelineCard> createState() => _TimelineCardState();
}

class _TimelineCardState extends State<TimelineCard> {
  double _scale = 1.0;

  void _bounce() {
    setState(() => _scale = 1.18);
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) setState(() => _scale = 1.0);
    });
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$hour:$min';
  }

  String _formatDate(DateTime dt) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[dt.month - 1]} ${dt.day}';
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final mood = entry.mood;

    return GestureDetector(
      onTap: _bounce,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 200),
        curve: Curves.elasticOut,
        child: Container(
          width: 90,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: mood.lightColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: mood.color.withValues(alpha: 0.35), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: mood.color.withValues(alpha: 0.18),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 48,
                height: 48,
                child: CustomPaint(painter: FacePainter(mood: mood, faceColor: mood.color)),
              ),
              const SizedBox(height: 8),
              Text(
                _formatDate(entry.timestamp),
                style: TextStyle(
                  fontSize: 11,
                  color: mood.color.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _formatTime(entry.timestamp),
                style: TextStyle(
                  fontSize: 10,
                  color: mood.color.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
