import 'package:flutter/material.dart';

class LessonTracingWidget extends StatefulWidget {
  const LessonTracingWidget({
    super.key,
    required this.letter,
    required this.onComplete,
  });

  final String letter;
  final ValueChanged<bool> onComplete;

  @override
  State<LessonTracingWidget> createState() => _LessonTracingWidgetState();
}

class _LessonTracingWidgetState extends State<LessonTracingWidget> {
  final List<Offset> _points = <Offset>[];
  bool _isTracing = false;
  bool _completed = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.deepPurple.shade100),
          ),
          child: GestureDetector(
            onPanStart: (details) {
              setState(() {
                _isTracing = true;
                _points.clear();
                _points.add(details.localPosition);
              });
            },
            onPanUpdate: (details) {
              setState(() {
                _points.add(details.localPosition);
              });
            },
            onPanEnd: (_) {
              setState(() {
                if (_points.length > 8) {
                  _isTracing = false;
                  _completed = true;
                  widget.onComplete(true);
                }
              });
            },
            child: Stack(
              children: [
                Center(
                  child: Text(
                    widget.letter,
                    style: const TextStyle(fontSize: 96, fontWeight: FontWeight.bold),
                  ),
                ),
                CustomPaint(
                  painter: _TracingPainter(_points),
                  size: Size.infinite,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _completed
              ? 'Nice tracing!'
              : _isTracing
              ? 'Keep tracing gently!'
              : 'Trace the letter with your finger.',
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}

class _TracingPainter extends CustomPainter {
  const _TracingPainter(this.points);

  final List<Offset> points;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) {
      return;
    }

    final paint = Paint()
      ..color = Colors.deepPurple
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    for (var index = 0; index < points.length - 1; index++) {
      canvas.drawLine(points[index], points[index + 1], paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TracingPainter oldDelegate) {
    return oldDelegate.points != points;
  }
}
