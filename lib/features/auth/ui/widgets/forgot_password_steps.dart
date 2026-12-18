import 'package:flutter/material.dart';

class ForgotPasswordSteps extends StatelessWidget {
  const ForgotPasswordSteps({super.key, required this.currentStep});

  final int currentStep;

  static const List<String> _steps = ['EMAIL', 'VERIFY', 'RESET'];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: List.generate(_steps.length, (index) {
        final isActive = index <= currentStep;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: index == _steps.length - 1 ? 0 : 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 3,
                  decoration: BoxDecoration(
                    color: isActive ? colors.primary : colors.outlineVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  '${index + 1} · ${_steps[index]}',
                  style: textTheme.labelSmall?.copyWith(
                    color: isActive ? colors.primary : colors.onSurfaceVariant,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
