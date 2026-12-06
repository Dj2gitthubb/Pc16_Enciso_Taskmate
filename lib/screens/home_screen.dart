import 'package:flutter/material.dart';

import '../data/sample_tasks.dart';
import '../data/task_storage.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import 'task_details_screen.dart';
import 'statistics_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController =
      TextEditingController();

  String searchQuery = '';
  String selectedFilter = 'All';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSavedTasks();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadSavedTasks() async {
    final savedTasks = await TaskStorage.loadTasks();

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    if (savedTasks.isNotEmpty) {
      setState(() {
        sampleTasks
          ..clear()
          ..addAll(savedTasks);
        isLoading = false;
      });
    } else {
      await TaskStorage.saveTasks(sampleTasks);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> completeTask(int index) async {
    setState(() {
      sampleTasks[index].toggleCompleted();
    });

    await TaskStorage.saveTasks(sampleTasks);
  }

  Future<void> deleteTask(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Task'),
          content: const Text(
            'Are you sure you want to delete this task?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      setState(() {
        sampleTasks.removeAt(index);
      });

      await TaskStorage.saveTasks(sampleTasks);
    }
  }

  Future<void> addTask() async {
    final Task? newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTaskScreen(),
      ),
    );

    if (newTask != null && mounted) {
      setState(() {
        sampleTasks.add(newTask);
      });

      await TaskStorage.saveTasks(sampleTasks);
    }
  }

  void openStatistics() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StatisticsScreen(),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final completedTasks =
        sampleTasks.where((task) => task.isCompleted).length;

    final filteredTasks = sampleTasks.where((task) {
      final title = task.title.toLowerCase();
      final subject = task.subject.toLowerCase();
      final query = searchQuery.toLowerCase();

      final matchesSearch =
          title.contains(query) || subject.contains(query);

      final matchesFilter =
          selectedFilter == 'All' ||
          (selectedFilter == 'Completed' && task.isCompleted) ||
          (selectedFilter == 'Pending' && !task.isCompleted);

      return matchesSearch && matchesFilter;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TaskMate',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Statistics',
            onPressed: openStatistics,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Task',
            onPressed: addTask,
          ),
        ],
      ),
      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    'Loading TaskMate...',
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, Student!',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Stay organized and finish your tasks.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Card(
                        color: colorScheme.primaryContainer,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 30,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Text(
                                            '${sampleTasks.length}',
                                            style: theme.textTheme.headlineSmall
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'Total Tasks',
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Text(
                                            '$completedTasks',
                                            style: theme.textTheme.headlineSmall
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'Completed',
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Icon(
                                  Icons.task_alt,
                                  size: 28,
                                  color: colorScheme.primary.withOpacity(0.18),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by title or subject',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                searchController.clear();

                                setState(() {
                                  searchQuery = '';
                                });
                              },
                            )
                          : null,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment<String>(
                        value: 'All',
                        label: Text('All'),
                      ),
                      ButtonSegment<String>(
                        value: 'Completed',
                        label: Text('Completed'),
                      ),
                      ButtonSegment<String>(
                        value: 'Pending',
                        label: Text('Pending'),
                      ),
                    ],
                    selected: {selectedFilter},
                    onSelectionChanged: (selection) {
                      setState(() {
                        selectedFilter = selection.first;
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Text(
                    'My Tasks',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: filteredTasks.isEmpty
                      ? Center(
                          child: Text(
                            'No tasks found.',
                            style: theme.textTheme.bodyLarge,
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredTasks.length,
                          itemBuilder: (context, index) {
                            final task = filteredTasks[index];
                            final originalIndex =
                                sampleTasks.indexOf(task);

                            return TaskCard(
                              task: task,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        TaskDetailsScreen(
                                      task: task,
                                    ),
                                  ),
                                ).then((_) {
                                  if (mounted) {
                                    setState(() {});
                                  }
                                });
                              },
                              onComplete: () {
                                completeTask(originalIndex);
                              },
                              onDelete: () {
                                deleteTask(originalIndex);
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            openStatistics();
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}