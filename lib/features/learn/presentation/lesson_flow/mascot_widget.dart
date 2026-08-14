import 'package:flutter/material.dart';

class MascotWidget extends StatelessWidget {
  const MascotWidget({
    super.key,
    required this.state,
    this.message,
    this.size = 120,
  });

  final MascotState state;
  final String? message;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      MascotState.idle => Colors.deepPurple.shade200,
      MascotState.happy => Colors.orange.shade200,
      MascotState.celebration => Colors.green.shade200,
      MascotState.encouragement => Colors.blue.shade200,
    };

    final emoji = switch (state) {
      MascotState.idle => '🌟',
      MascotState.happy => '😊',
      MascotState.celebration => '🎉',
      MascotState.encouragement => '💛',
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withValues(alpha: 0.16),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Text(emoji, style: TextStyle(fontSize: size * 0.42)),
          ),
        ),
        if (message != null && message!.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            message!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ],
    );
  }
}

enum MascotState { idle, happy, celebration, encouragement }
