import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecentSearchesSection extends StatelessWidget {
  const RecentSearchesSection({
    super.key,
    required this.searches,
    required this.onClear,
    required this.onSelect,
  });

  final List<String> searches;
  final VoidCallback onClear;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (searches.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      spacing: 10.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('RECENT SEARCHES', style: textTheme.labelSmall),
            GestureDetector(
              onTap: onClear,
              child: Text(
                'Clear',
                style: textTheme.labelSmall?.copyWith(color: colors.primary),
              ),
            ),
          ],
        ),
        Column(
          children: [
            for (int i = 0; i < searches.length; i++) ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                tileColor: AppColors.primary,
                dense: true,
                leading: Icon(Icons.history, color: colors.onSurfaceVariant),
                title: Text(searches[i], style: textTheme.bodyMedium),
                trailing: Icon(
                  Icons.north_west,
                  size: 18.sp,
                  color: colors.onSurfaceVariant,
                ),
                onTap: () => onSelect(searches[i]),
              ),

              if (i != searches.length - 1)
                Divider(
                  height: 1,
                  thickness: 0.6,
                  color: colors.outlineVariant,
                ),
            ],
          ],
        ),
      ],
    );
  }
}
