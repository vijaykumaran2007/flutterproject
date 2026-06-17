import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good Morning, Vijay', style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text('Today is looking productive', style: theme.textTheme.displayMedium?.copyWith(fontSize: 24)),
                    ],
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: theme.cardTheme.color,
                    child: PhosphorIcon(PhosphorIcons.user(), color: theme.textTheme.bodyLarge?.color),
                  ).animate().scale(delay: 200.ms, curve: AppTheme.easeOutCurve),
                ],
              ),
              const SizedBox(height: 32),
              
              // Progress Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppTheme.accentColor.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Daily Progress', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.accentColor)),
                        const SizedBox(height: 8),
                        Text('8/12 Tasks Completed', style: theme.textTheme.bodyMedium),
                      ],
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: CircularProgressIndicator(
                            value: 0.67,
                            backgroundColor: theme.scaffoldBackgroundColor.withOpacity(0.5),
                            color: AppTheme.accentColor,
                            strokeWidth: 6,
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        Text('67%', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700, color: AppTheme.accentColor)),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1, end: 0, curve: AppTheme.easeOutCurve),
              
              const SizedBox(height: 32),
              
              // Upcoming Reminder
              Text('Up Next', style: theme.textTheme.displayMedium?.copyWith(fontSize: 20)).animate().fadeIn(delay: 200.ms),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: theme.dividerColor.withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: PhosphorIcon(PhosphorIcons.code(), color: AppTheme.accentColor),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Python Study', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text('Starts in 32 Minutes', style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.accentColor)),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1, end: 0, curve: AppTheme.easeOutCurve),
              
              const SizedBox(height: 32),
              
              // Timeline Preview
              Text("Today's Schedule", style: theme.textTheme.displayMedium?.copyWith(fontSize: 20)).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 16),
              // Dummy timeline
              _buildTimelineItem(context, '7:00 AM', 'Workout', true).animate().fadeIn(delay: 500.ms),
              _buildTimelineItem(context, '9:00 AM', 'College', true).animate().fadeIn(delay: 550.ms),
              _buildTimelineItem(context, '6:00 PM', 'Python Study', false).animate().fadeIn(delay: 600.ms),
              _buildTimelineItem(context, '9:00 PM', 'Revision', false).animate().fadeIn(delay: 650.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem(BuildContext context, String time, String title, bool isPast) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(
              time,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isPast ? theme.textTheme.bodyMedium?.color?.withOpacity(0.5) : theme.textTheme.bodyMedium?.color,
                fontWeight: isPast ? FontWeight.normal : FontWeight.w600,
              ),
            ),
          ),
          Container(
            width: 2,
            height: 40,
            color: isPast ? AppTheme.accentColor.withOpacity(0.5) : theme.dividerColor.withOpacity(0.1),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: isPast ? FontWeight.normal : FontWeight.w600,
                color: isPast ? theme.textTheme.bodyMedium?.color : theme.textTheme.bodyLarge?.color,
                decoration: isPast ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
