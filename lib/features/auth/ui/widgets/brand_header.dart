import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:flutter/material.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          isDark ? AppAssets.primeLogoDark : AppAssets.primeLogoLight,
          width: 40,
        ),
        const SizedBox(width: 10),
        Text('PRIME', style: Theme.of(context).textTheme.headlineMedium),
      ],
    );
  }
}
