import '../models/task.dart';

List<Task> sampleTasks = [
  Task(
    id: '1',
    title: 'Complete Flutter Project',
    description: 'Continue building the TaskMate application.',
    subject: 'Mobile Development',
    dueDate: DateTime.now().add(const Duration(days: 2)),
  ),
  Task(
    id: '2',
    title: 'Study Programming',
    description: 'Review Dart and Flutter lessons.',
    subject: 'Programming',
    dueDate: DateTime.now().add(const Duration(days: 3)),
  ),
  Task(
    id: '3',
    title: 'Submit Assignment',
    description: 'Prepare and submit the school activity.',
    subject: 'School Work',
    dueDate: DateTime.now().add(const Duration(days: 1)),
  ),
];