import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile & Settings', style: theme.textTheme.displayMedium?.copyWith(fontSize: 24)),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppTheme.accentColor.withOpacity(0.1),
            child: PhosphorIcon(PhosphorIcons.user(), size: 32, color: AppTheme.accentColor),
          ).animate().scale(),
          const SizedBox(height: 16),
          Center(child: Text('Vijay', style: theme.textTheme.displayMedium?.copyWith(fontSize: 24))),
          Center(child: Text('vijay@example.com', style: theme.textTheme.bodyMedium)),
          const SizedBox(height: 32),
          
          _buildSectionHeader('Preferences', theme),
          _buildListTile('Notifications', PhosphorIcons.bell(), theme),
          _buildListTile('Voice Settings', PhosphorIcons.microphone(), theme),
          _buildListTile('Theme', PhosphorIcons.moon(), theme),
          
          const SizedBox(height: 24),
          _buildSectionHeader('AI Assistant', theme),
          _buildListTile('Personality', PhosphorIcons.sparkle(), theme),
          _buildListTile('Scheduling Habits', PhosphorIcons.calendar(), theme),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 8),
      child: Text(title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.accentColor)),
    );
  }

  Widget _buildListTile(String title, IconData icon, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withOpacity(0.1)),
      ),
      child: ListTile(
        leading: PhosphorIcon(icon, color: theme.textTheme.bodyMedium?.color),
        title: Text(title, style: theme.textTheme.bodyLarge),
        trailing: PhosphorIcon(PhosphorIcons.caretRight(), color: theme.textTheme.bodyMedium?.color, size: 16),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onTap: () {},
      ),
    );
  }
}
