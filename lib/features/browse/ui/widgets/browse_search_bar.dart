import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';
import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/features/browse/ui/widgets/recent_searches_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrowseSearchBar extends StatefulWidget {
  const BrowseSearchBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.hasQuery,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;

  @override
  State<BrowseSearchBar> createState() => _BrowseSearchBarState();
}

class _BrowseSearchBarState extends State<BrowseSearchBar> {
  static const String _recentSearchesKey = 'recent_searches';
  static const int _maxRecentSearches = 3;

  final SharedPrefsUtils _prefs = getIt<SharedPrefsUtils>();

  List<String> _recentSearches = [];

  @override
  void initState() {
    super.initState();

    _loadRecentSearches();

    widget.focusNode.addListener(_onFocusChanged);
    widget.controller.addListener(_onControllerChanged);
  }

  void _loadRecentSearches() {
    final savedSearches = _prefs.getData(key: _recentSearchesKey);

    if (savedSearches is List) {
      _recentSearches = savedSearches.whereType<String>().toList();
    }
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _saveRecentSearch(String value) async {
    final query = value.trim();

    if (query.isEmpty) return;

    setState(() {
      _recentSearches.removeWhere(
        (item) => item.toLowerCase() == query.toLowerCase(),
      );

      _recentSearches.insert(0, query);

      if (_recentSearches.length > _maxRecentSearches) {
        _recentSearches = _recentSearches.take(_maxRecentSearches).toList();
      }
    });

    await _prefs.saveData(key: _recentSearchesKey, value: _recentSearches);
  }

  Future<void> _clearRecentSearches() async {
    setState(() {
      _recentSearches.clear();
    });

    await _prefs.removeData(key: _recentSearchesKey);
  }

  void _confirmClearRecentSearches() {
    DialogUtils.showMessage(
      context: context,
      title: 'Clear recent searches',
      message: 'Are you sure you want to delete all recent searches?',
      posActionName: 'Clear',
      posAction: _clearRecentSearches,
      negActionName: 'Cancel',
      isDestructive: true,
    );
  }

  void _selectRecentSearch(String value) {
    widget.controller.text = value;
    widget.onChanged(value);
    widget.focusNode.unfocus();
  }

  Future<void> _submitSearch(String value) async {
    await _saveRecentSearch(value);

    widget.onSubmitted(value);
    widget.focusNode.unfocus();
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final showRecentSearches =
        widget.focusNode.hasFocus &&
        widget.controller.text.trim().isEmpty &&
        _recentSearches.isNotEmpty;

    return Container(
      padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10.h, top: 5.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: colors.outlineVariant)),
      ),
      child: Column(
        spacing: 15.h,
        children: [
          TextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            textInputAction: TextInputAction.search,
            onChanged: widget.onChanged,
            onSubmitted: _submitSearch,
            decoration: InputDecoration(
              fillColor: colors.surfaceContainerLow,
              hintText: 'Search',
              hintStyle: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              contentPadding: EdgeInsets.zero,
              prefixIcon: Padding(
                padding: EdgeInsets.only(left: 16.w, right: 10.w),
                child: Image.asset(
                  AppAssets.searchIcon,
                  color: colors.onSurface,
                ),
              ),
              prefixIconConstraints: BoxConstraints(
                maxHeight: 48.h,
                maxWidth: 48.w,
              ),
              suffixIcon: widget.hasQuery
                  ? GestureDetector(
                      onTap: widget.onClear,
                      child: Container(
                        padding: EdgeInsets.all(4.sp),
                        margin: EdgeInsets.only(right: 16.w, left: 10.w),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHigh,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close),
                      ),
                    )
                  : null,
            ),
          ),

          if (showRecentSearches)
            RecentSearchesSection(
              searches: _recentSearches,
              onClear: _confirmClearRecentSearches,
              onSelect: _selectRecentSearch,
            ),
        ],
      ),
    );
  }
}
