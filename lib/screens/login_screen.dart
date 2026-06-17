import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'onboarding_screen.dart';
import '../theme.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.accentColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.accentColor.withOpacity(0.3),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
              ).animate().scale(curve: AppTheme.easeOutCurve, duration: 600.ms),
              const SizedBox(height: 32),
              Text(
                'Welcome to Aura AI',
                textAlign: TextAlign.center,
                style: theme.textTheme.displayMedium?.copyWith(fontSize: 32),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
              const SizedBox(height: 16),
              Text(
                'Your intelligent daily planner.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.textTheme.bodyMedium?.color),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
              const Spacer(),
              
              // Login Buttons
              _buildAuthButton(
                context, 
                'Continue with Google', 
                PhosphorIcons.googleLogo(PhosphorIconsStyle.fill),
                theme.cardTheme.color!,
                theme.textTheme.bodyLarge!.color!,
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
              const SizedBox(height: 16),
              _buildAuthButton(
                context, 
                'Continue with Email', 
                PhosphorIcons.envelopeSimple(PhosphorIconsStyle.fill),
                theme.cardTheme.color!,
                theme.textTheme.bodyLarge!.color!,
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
              const SizedBox(height: 16),
              _buildAuthButton(
                context, 
                'Continue as Guest', 
                PhosphorIcons.user(PhosphorIconsStyle.fill),
                AppTheme.accentColor,
                Colors.white,
                isPrimary: true,
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0, curve: AppTheme.easeOutCurve),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAuthButton(BuildContext context, String text, IconData icon, Color bgColor, Color textColor, {bool isPrimary = false}) {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isPrimary ? BorderSide.none : BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
          ),
        ),
        onPressed: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const OnboardingScreen()),
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PhosphorIcon(icon, color: textColor, size: 24),
            const SizedBox(width: 12),
            Text(text, style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
