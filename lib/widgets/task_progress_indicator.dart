import 'package:flutter/material.dart';

class TaskProgressIndicator extends StatelessWidget {
  final double progress;

  const TaskProgressIndicator({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progress.clamp(0.0, 1.0),
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
        ),
        const SizedBox(height: 8),
        Text(
          '${(progress.clamp(0.0, 1.0) * 100).toStringAsFixed(0)}% completed',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}