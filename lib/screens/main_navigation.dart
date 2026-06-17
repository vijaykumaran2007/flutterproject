import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'home_screen.dart';
import 'tasks_screen.dart';
import 'ai_chat_screen.dart';
import 'analytics_screen.dart';
import 'profile_screen.dart';
import '../theme.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({Key? key}) : super(key: key);

  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const TasksScreen(),
    const AiChatScreen(),
    const AnalyticsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        indicatorColor: AppTheme.accentColor.withOpacity(0.15),
        destinations: [
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIcons.house()),
            selectedIcon: PhosphorIcon(PhosphorIcons.house(PhosphorIconsStyle.fill), color: AppTheme.accentColor),
            label: 'Home',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIcons.checkSquareOffset()),
            selectedIcon: PhosphorIcon(PhosphorIcons.checkSquareOffset(PhosphorIconsStyle.fill), color: AppTheme.accentColor),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIcons.sparkle()),
            selectedIcon: PhosphorIcon(PhosphorIcons.sparkle(PhosphorIconsStyle.fill), color: AppTheme.accentColor),
            label: 'Aura AI',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIcons.chartBar()),
            selectedIcon: PhosphorIcon(PhosphorIcons.chartBar(PhosphorIconsStyle.fill), color: AppTheme.accentColor),
            label: 'Analytics',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIcons.user()),
            selectedIcon: PhosphorIcon(PhosphorIcons.user(PhosphorIconsStyle.fill), color: AppTheme.accentColor),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
