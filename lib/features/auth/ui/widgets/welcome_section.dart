import 'package:flutter/material.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key, required this.selectedTabIndex});

  final int selectedTabIndex;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final isRegister = selectedTabIndex == 1;

    return Column(
      children: [
        Text(
          isRegister ? 'Create your account' : 'Welcome back',
          textAlign: TextAlign.center,
          style: textTheme.headlineLarge,
        ),
        const SizedBox(height: 8),
        Text(
          isRegister
              ? 'Join PRIME for curated drops and 2-day delivery.'
              : 'Sign in to access your bag, saved pieces, and orders.',
          textAlign: TextAlign.center,
          style: textTheme.bodySmall,
        ),
      ],
    );
  }
}
