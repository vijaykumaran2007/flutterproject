import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlanMyDaySummaryScreen extends StatefulWidget {
  const PlanMyDaySummaryScreen({Key? key}) : super(key: key);

  @override
  State<PlanMyDaySummaryScreen> createState() => _PlanMyDaySummaryScreenState();
}

class _PlanMyDaySummaryScreenState extends State<PlanMyDaySummaryScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  final Color _bgColor = const Color(0xFF0B1326);
  final Color _primaryColor = const Color(0xFFC0C1FF);
  final Color _onPrimaryColor = const Color(0xFF1000A9);
  final Color _secondaryColor = const Color(0xFF4EDEA3);
  final Color _surfaceContainerColor = const Color(0xFF171F33);
  final Color _surfaceContainerHighestColor = const Color(0xFF2D3449);
  final Color _outlineColor = const Color(0xFF908FA0);
  final Color _outlineVariantColor = const Color(0xFF464554);
  final Color _onSurfaceColor = const Color(0xFFDAE2FD);
  final Color _onSurfaceVariantColor = const Color(0xFFC7C4D7);
  final Color _glassColor = const Color.fromRGBO(30, 41, 59, 0.5);
  final Color _glassBorderColor = const Color.fromRGBO(255, 255, 255, 0.04);

  final List<_TimelineData> _items = [
    _TimelineData(
      time: '08:30 AM',
      icon: Icons.light_mode_outlined,
      title: 'Morning Kickoff',
      description: 'Reviewing priorities and checking inbox (15 min).',
    ),
    _TimelineData(
      time: '09:00 AM',
      icon: Icons.psychology_outlined,
      title: 'Deep Work: Python Engine',
      description: 'High focus window for backend architecture and API optimization.',
      tags: ['Code', 'Critical'],
      isActive: true,
    ),
    _TimelineData(
      time: '01:00 PM',
      icon: Icons.restaurant_outlined,
      title: 'Nutritional Break',
      description: 'Mindful lunch and short digital detox walk.',
    ),
    _TimelineData(
      time: '03:00 PM',
      icon: Icons.groups_outlined,
      title: 'Client Sync: UI Design',
      description: 'Presentation of new design system anchors and feedback session.',
    ),
    _TimelineData(
      time: '06:00 PM',
      icon: Icons.fitness_center_outlined,
      title: 'HIIT Workout',
      description: 'Resetting neurochemistry with a high-intensity session.',
    ),
    _TimelineData(
      time: '08:00 PM',
      icon: Icons.terminal_outlined,
      title: 'Learning: Python ML',
      description: 'Reviewing scikit-learn documentation and model training basics.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 16),
                      _buildHeader(),
                      const SizedBox(height: 48),
                      _buildTimeline(),
                      const SizedBox(height: 140), // Space for bottom bar
                    ],
                  ),
                ),
              ),
            ],
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: _bgColor,
      pinned: true,
      elevation: 0,
      expandedHeight: 80,
      collapsedHeight: 80,
      automaticallyImplyLeading: false,
      flexibleSpace: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _outlineVariantColor),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBAy8efgJu3rxcXYL-ZvC_JVv2ZRszUmfElueqLJSTe3Zo_2mpqoARoLr5ZA6homWTu9yu9wu3NTGhCjyhhnUOq1XuSf2rO2GyI7F2CWoAteaONh8GL5_ada36w3OIKQBxp4Y7Yi7Z4lANOVDiXJW7URYfn4V3EAyCCnD33k__XknGECHU7IqRx-f6_G24tGGf7iHNiorlpJQpV09bt4nl_9q_PHg9xp469TUWrf8CITMpkAma8frSTpeWzFFR47Q_vxy4zXGTk4keI'
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Good Morning, Alex',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: _primaryColor,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.notifications_outlined, color: _primaryColor),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            return Opacity(
              opacity: 0.6 + (_pulseController.value * 0.4),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF8083FF).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, size: 16, color: _primaryColor),
                    const SizedBox(width: 8),
                    Text(
                      'AI OPTIMIZED PLAN FOR TODAY',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.05,
                        color: _primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Text(
          'Your schedule has been optimized for peak cognitive performance and deep work windows.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.5,
            color: _onSurfaceVariantColor,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeline() {
    return Stack(
      children: [
        // Background line
        Positioned(
          left: 11,
          top: 16,
          bottom: 16,
          child: Container(
            width: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _outlineVariantColor,
                  const Color(0xFF8083FF),
                  _outlineVariantColor,
                ],
              ),
            ),
          ),
        ),
        Column(
          children: _items.map((item) => _buildTimelineItem(item)).toList(),
        ),
      ],
    );
  }

  Widget _buildTimelineItem(_TimelineData item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline dot
          Container(
            margin: const EdgeInsets.only(top: 12),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item.isActive ? _primaryColor : _surfaceContainerColor,
                    border: Border.all(
                      color: item.isActive ? _primaryColor : _outlineVariantColor,
                      width: 2,
                    ),
                    boxShadow: item.isActive
                        ? [BoxShadow(color: const Color(0xFF8083FF).withOpacity(0.15), blurRadius: 20, spreadRadius: 0)]
                        : null,
                  ),
                ),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item.isActive ? _onPrimaryColor : _outlineColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Glass card
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: _glassColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _glassBorderColor),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: item.isActive ? _primaryColor : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      boxShadow: item.isActive
                          ? [BoxShadow(color: const Color(0xFF8083FF).withOpacity(0.15), blurRadius: 20)]
                          : null,
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.time,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.05,
                                color: item.isActive ? _primaryColor : _secondaryColor,
                              ),
                            ),
                            Icon(
                              item.icon,
                              size: 18,
                              color: item.isActive ? _primaryColor : _onSurfaceVariantColor,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.title,
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: _onSurfaceColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: _onSurfaceVariantColor,
                            height: 1.4,
                          ),
                        ),
                        if (item.tags != null) ...[
                          const SizedBox(height: 12),
                          Row(
                            children: item.tags!.map((tag) => Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _surfaceContainerHighestColor,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Text(
                                tag.toUpperCase(),
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.05, // approximating tracking-tighter
                                  color: _outlineColor,
                                ),
                              ),
                            )).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              _bgColor,
              _bgColor.withOpacity(0.9),
              _bgColor.withOpacity(0.0),
            ],
            stops: const [0.0, 0.7, 1.0],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                foregroundColor: _onPrimaryColor,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
                elevation: 8,
                shadowColor: const Color(0xFF8083FF).withOpacity(0.3),
              ),
              child: Text(
                'Accept Plan',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: _surfaceContainerColor,
                      foregroundColor: _onSurfaceColor,
                      minimumSize: const Size(0, 48),
                      side: BorderSide(color: _outlineVariantColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    child: Text(
                      'Modify Plan',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: _surfaceContainerColor,
                      foregroundColor: _onSurfaceColor,
                      minimumSize: const Size(0, 48),
                      side: BorderSide(color: _outlineVariantColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.refresh, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          'Regenerate',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineData {
  final String time;
  final IconData icon;
  final String title;
  final String description;
  final List<String>? tags;
  final bool isActive;

  _TimelineData({
    required this.time,
    required this.icon,
    required this.title,
    required this.description,
    this.tags,
    this.isActive = false,
  });
}
