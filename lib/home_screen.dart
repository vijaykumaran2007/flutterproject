import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'models/task.dart';
import 'widgets/task_card.dart';
import 'widgets/add_task_sheet.dart';
import 'theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Workout',
      duration: '1h',
      startTime: '7:00 PM',
      endTime: '8:00 PM',
      isCompleted: true,
    ),
    Task(
      id: '2',
      title: 'Python Study',
      duration: '2h',
      startTime: '8:15 PM',
      endTime: '10:15 PM',
      isCompleted: false,
    ),
    Task(
      id: '3',
      title: 'Assignment',
      duration: '45m',
      startTime: '10:15 PM',
      endTime: '11:00 PM',
      isCompleted: false,
    ),
  ];

  void _toggleTaskCompletion(String id) {
    setState(() {
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        final task = _tasks[index];
        _tasks[index] = Task(
          id: task.id,
          title: task.title,
          duration: task.duration,
          startTime: task.startTime,
          endTime: task.endTime,
          isCompleted: !task.isCompleted,
        );
      }
    });
  }

  void _removeTask(String id) {
    setState(() {
      _tasks.removeWhere((t) => t.id == id);
    });
  }

  void _showAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddTaskSheet(
        onTaskAdded: (newTask) {
          setState(() {
            _tasks.insert(0, newTask); // Add to the top
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final incompleteCount = _tasks.where((t) => !t.isCompleted).length;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today',
                        style: theme.textTheme.displayMedium,
                      ).animate().fadeIn(duration: 400.ms, curve: AppTheme.easeOutCurve).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
                      const SizedBox(height: 4),
                      Text(
                        '$incompleteCount tasks remaining',
                        style: theme.textTheme.bodyMedium,
                      ).animate().fadeIn(delay: 100.ms, duration: 400.ms, curve: AppTheme.easeOutCurve).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
                    ],
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppTheme.accentColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: PhosphorIcon(
                        PhosphorIcons.brain(),
                        color: AppTheme.accentColor,
                        size: 24,
                      ),
                    ),
                  ).animate().scale(delay: 200.ms, duration: 400.ms, curve: AppTheme.easeOutCurve),
                ],
              ),
              const SizedBox(height: 40),
              
              // Timeline / Task List
              Expanded(
                child: _tasks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            PhosphorIcon(
                              PhosphorIcons.checkCircle(),
                              size: 48,
                              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "You're all caught up!",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: theme.textTheme.bodyMedium?.color,
                              ),
                            )
                          ],
                        ),
                      ).animate().fadeIn(delay: 300.ms)
                    : ListView.builder(
                        itemCount: _tasks.length,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          final task = _tasks[index];
                          return Dismissible(
                            key: Key(task.id),
                            direction: DismissDirection.endToStart,
                            onDismissed: (_) {
                              _removeTask(task.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Task rescheduled by AI.', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white)),
                                  backgroundColor: const Color(0xFF141414),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  action: SnackBarAction(
                                    label: 'Undo',
                                    textColor: AppTheme.accentColor,
                                    onPressed: () {
                                      setState(() {
                                        _tasks.insert(index, task);
                                      });
                                    },
                                  ),
                                ),
                              );
                            },
                            background: Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.symmetric(horizontal: 24),
                              decoration: BoxDecoration(
                                color: isDark ? Colors.white10 : Colors.black12,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              alignment: Alignment.centerRight,
                              child: PhosphorIcon(
                                PhosphorIcons.calendarPlus(),
                                color: theme.textTheme.bodyMedium?.color,
                              ),
                            ),
                            child: TaskCard(
                              task: task,
                              onComplete: () => _toggleTaskCompletion(task.id),
                            ).animate(delay: (100 + (index * 50)).ms).fadeIn(duration: 300.ms, curve: AppTheme.easeOutCurve).slideY(begin: 0.1, end: 0, curve: AppTheme.easeOutCurve),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskSheet,
        backgroundColor: AppTheme.accentColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        label: const Text('Add Task', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
        icon: PhosphorIcon(PhosphorIcons.plus(), color: Colors.white, size: 20),
      ).animate().scale(delay: 600.ms, duration: 400.ms, curve: AppTheme.easeOutCurve),
    );
  }
}
