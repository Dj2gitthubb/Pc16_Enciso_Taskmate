import 'package:flutter/material.dart';

import '../models/task.dart';
import '../widgets/task_status_badge.dart';
import 'edit_task_screen.dart';

class TaskDetailsScreen extends StatefulWidget {
  final Task task;

  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailsScreen> createState() =>
      _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  Future<void> openEditScreen() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EditTaskScreen(
          task: widget.task,
        ),
      ),
    );

    if (result == true && mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: openEditScreen,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.task.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Text('Description'),
            const SizedBox(height: 8),
            Text(widget.task.description),
            const SizedBox(height: 16),
            const Text('Subject'),
            const SizedBox(height: 8),
            Text(widget.task.subject),
            const SizedBox(height: 16),
            const Text('Due Date'),
            const SizedBox(height: 8),
            Text(
              '${widget.task.dueDate.day}/'
              '${widget.task.dueDate.month}/'
              '${widget.task.dueDate.year}',
            ),
            const SizedBox(height: 16),
            const Text('Status'),
            const SizedBox(height: 8),
            TaskStatusBadge(
              isCompleted: widget.task.isCompleted,
            ),
          ],
        ),
      ),
    );
  }
}