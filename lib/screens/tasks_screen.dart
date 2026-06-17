import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../theme.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/task_card.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({Key? key}) : super(key: key);

  @override
  _TasksScreenState createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks', style: theme.textTheme.displayMedium?.copyWith(fontSize: 24)),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: AppTheme.accentColor,
          labelColor: AppTheme.accentColor,
          unselectedLabelColor: theme.textTheme.bodyMedium?.color,
          tabs: const [
            Tab(text: 'Today'),
            Tab(text: 'Tomorrow'),
            Tab(text: 'Upcoming'),
            Tab(text: 'Completed'),
            Tab(text: 'Missed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTasksList(),
          _buildEmptyState('No tasks for tomorrow yet.'),
          _buildEmptyState('No upcoming tasks scheduled.'),
          _buildEmptyState('Your completed tasks will appear here.'),
          _buildEmptyState('Great job, no missed tasks!'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddTaskSheet(
              onTaskAdded: (newTask) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${newTask.title} added to schedule.')),
                );
              },
            ),
          );
        },
        backgroundColor: AppTheme.accentColor,
        child: PhosphorIcon(PhosphorIcons.plus(), color: Colors.white),
      ).animate().scale(delay: 200.ms, curve: AppTheme.easeOutCurve),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PhosphorIcon(PhosphorIcons.coffee(), size: 48, color: Theme.of(context).dividerColor),
          const SizedBox(height: 16),
          Text(message, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    ).animate().fadeIn();
  }

  Widget _buildTasksList() {
    // Mock list
    final tasks = [
      Task(id: '1', title: 'Python Learning', duration: '2h', startTime: '8:00 PM', endTime: '10:00 PM', isCompleted: false),
    ];
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return TaskCard(task: tasks[index], onComplete: () {}).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.1, end: 0);
      },
    );
  }
}
