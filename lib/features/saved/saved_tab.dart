import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SavedTab extends StatefulWidget {
  const SavedTab({super.key});

  @override
  State<SavedTab> createState() => _SavedTabState();
}

class _SavedTabState extends State<SavedTab> {
  ColorScheme get _colors => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _colors.surface,
      body: Column(
        children: [
          _filterBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 19.h, 20.w, 20.h),
              child: Column(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterBar() {
    final labels = ['All', 'In Bag', 'Not in Bag'];

    return Container(
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: _colors.outlineVariant)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 12.h),
      child: Container(
        height: 45.h,
        padding: EdgeInsets.all(5.w),
        decoration: BoxDecoration(
          color: _colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(14.w),
          border: Border.all(color: _colors.outlineVariant),
        ),
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _filter = i),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: i == _filter
                        ? BoxDecoration(
                            color: _colors.primary.withAlpha(40),
                            borderRadius: BorderRadius.circular(10.w),
                          )
                        : null,
                    child: Text(
                      labels[i],
                      style: i == _filter
                          ? _textTheme.labelSmall?.copyWith(
                              color: _colors.primary,
                            )
                          : _textTheme.labelSmall,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
