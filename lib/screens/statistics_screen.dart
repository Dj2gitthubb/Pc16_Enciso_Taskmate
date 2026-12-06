import 'package:flutter/material.dart';

import '../data/sample_tasks.dart';
import '../models/task.dart';
import '../widgets/task_progress_indicator.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final List<Task> tasks = sampleTasks;

    final int totalTasks = tasks.length;
    final int completedTasks =
        tasks.where((task) => task.isCompleted).length;
    final int pendingTasks = totalTasks - completedTasks;

    final double completionRate =
        totalTasks == 0 ? 0 : completedTasks / totalTasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Task Overview',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _buildStatisticCard(
              context,
              title: 'Total Tasks',
              value: totalTasks.toString(),
              color: colorScheme.primary,
            ),
            const SizedBox(height: 12),
            _buildStatisticCard(
              context,
              title: 'Completed Tasks',
              value: completedTasks.toString(),
              color: colorScheme.tertiary,
            ),
            const SizedBox(height: 12),
            _buildStatisticCard(
              context,
              title: 'Pending Tasks',
              value: pendingTasks.toString(),
              color: colorScheme.secondary,
            ),
            const SizedBox(height: 28),
            Text(
              'Completion Progress',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            TaskProgressIndicator(
              progress: completionRate,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticCard(
    BuildContext context, {
    required String title,
    required String value,
    required Color color,
  }) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        title: Text(
          title,
          style: theme.textTheme.bodyLarge,
        ),
        trailing: Text(
          value,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}