import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../models/task.dart';
import '../theme.dart';

class TaskCard extends StatefulWidget {
  final Task task;
  final VoidCallback onComplete;

  const TaskCard({
    Key? key,
    required this.task,
    required this.onComplete,
  }) : super(key: key);

  @override
  _TaskCardState createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onComplete();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: AppTheme.easeOutCurve,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: widget.task.isCompleted 
                ? theme.cardTheme.color?.withOpacity(0.5) 
                : theme.cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.task.isCompleted 
                  ? (isDark ? Colors.white10 : Colors.black12)
                  : (isDark ? Colors.white24 : Colors.black26),
              width: 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status Icon
              Container(
                margin: const EdgeInsets.only(top: 2, right: 16),
                child: PhosphorIcon(
                  widget.task.isCompleted ? PhosphorIcons.checkCircle(PhosphorIconsStyle.fill) : PhosphorIcons.circle(),
                  color: widget.task.isCompleted ? AppTheme.accentColor : theme.textTheme.bodyMedium?.color,
                  size: 24,
                ),
              ),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.task.title,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: widget.task.isCompleted ? TextDecoration.lineThrough : null,
                        color: widget.task.isCompleted ? theme.textTheme.bodyMedium?.color : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        PhosphorIcon(
                          PhosphorIcons.clock(),
                          size: 16,
                          color: theme.textTheme.bodyMedium?.color,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${widget.task.startTime} - ${widget.task.endTime} • ${widget.task.duration}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
