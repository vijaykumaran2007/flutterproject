import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'main_navigation.dart';
import '../theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainNavigation()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              // Progress Bar
              Row(
                children: List.generate(3, (index) {
                  return Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 8),
                      height: 4,
                      decoration: BoxDecoration(
                        color: index <= _currentStep ? AppTheme.accentColor : theme.dividerColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 48),
              
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: _buildStepContent(theme, _currentStep),
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: Text(
                    _currentStep == 2 ? 'Get Started' : 'Continue',
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(ThemeData theme, int step) {
    switch (step) {
      case 0:
        return _buildStepLayout(
          theme,
          key: const ValueKey(0),
          title: 'What is your occupation?',
          options: ['Student', 'Employee', 'Freelancer', 'Other'],
        );
      case 1:
        return _buildStepLayout(
          theme,
          key: const ValueKey(1),
          title: 'When are you most productive?',
          options: ['Morning', 'Afternoon', 'Night'],
        );
      case 2:
        return _buildStepLayout(
          theme,
          key: const ValueKey(2),
          title: 'Hours for personal goals?',
          options: ['1-2 hours', '3-4 hours', '5+ hours'],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStepLayout(ThemeData theme, {required Key key, required String title, required List<String> options}) {
    return Column(
      key: key,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.displayMedium?.copyWith(fontSize: 32)),
        const SizedBox(height: 32),
        ...options.map((option) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor.withOpacity(0.1)),
            ),
            child: Text(option, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
          );
        }).toList(),
      ],
    );
  }
}
