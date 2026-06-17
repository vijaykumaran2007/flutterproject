import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Analytics', style: theme.textTheme.displayMedium?.copyWith(fontSize: 24)),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PhosphorIcon(PhosphorIcons.chartLineUp(), size: 48, color: theme.dividerColor),
            const SizedBox(height: 16),
            Text('Analytics coming soon', style: theme.textTheme.bodyMedium),
          ],
        ).animate().fadeIn(),
      ),
    );
  }
}
