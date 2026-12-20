import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimeSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAll;

  const PrimeSectionHeader({super.key, required this.title, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: textTheme.headlineMedium),
          ViewAllLink(onTap: onViewAll),
        ],
      ),
    );
  }
}

class ViewAllLink extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? color;

  const ViewAllLink({super.key, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Text(
        'View All',
        style: textTheme.labelSmall?.copyWith(
          color: color ?? colorScheme.primary,
        ),
      ),
    );
  }
}
