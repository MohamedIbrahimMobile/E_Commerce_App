import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/toast_message.dart';
import 'package:e_commerce_app/core/widgets/bag_button.dart';
import 'package:e_commerce_app/features/browse/ui/browse_screen.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_state.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/cubit/home_cubit.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/home_tab.dart';
import 'package:e_commerce_app/features/profile/ui/profile_tab.dart';
import 'package:e_commerce_app/features/saved/ui/saved_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final GlobalKey<BrowseScreenState> _browseKey =
      GlobalKey<BrowseScreenState>();

  final List<String> _titleScreen = ['PRIME', 'Browse', 'Saved', 'Profile'];

  final List<BottomNavigationBarItem> _items = const [
    BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
    BottomNavigationBarItem(
      icon: Icon(Icons.grid_view_rounded),
      label: 'Browse',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.favorite_rounded), label: 'Saved'),
    BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colors = theme.colorScheme;

    return BlocListener<CartCubit, CartState>(
      listener: (context, state) {
        final colors = Theme.of(context).colorScheme;

        if (state is CartActionSuccessState) {
          ToastMessage.toastMsg(
            state.message,
            colors.primary,
            colors.onPrimary,
          );
        } else if (state is CartErrorState) {
          ToastMessage.toastMsg(state.message, colors.error, colors.onError);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 53.w,
          titleSpacing: 8.w,
          leading: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Image.asset(
              isDark ? AppAssets.primeLogoDark : AppAssets.primeLogoLight,
            ),
          ),
          title: Text(
            _titleScreen[_selectedIndex],
            style: AppStyles.appBarTitle,
          ),
          actionsPadding: EdgeInsets.only(right: 16.w),
          actions: [
            if (_selectedIndex == 0)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _selectedIndex = 1;
                  });
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _browseKey.currentState?.focusSearch();
                  });
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(45.w, 45.h),
                  backgroundColor: colors.surfaceContainerLow,
                  padding: EdgeInsets.zero,
                  side: BorderSide(width: 1, color: colors.outlineVariant),
                ),
                child: Image.asset(
                  AppAssets.searchIcon,
                  color: colors.onSurface,
                  width: 16.w,
                ),
              ),
            SizedBox(width: 2.w),
            BagButton(),
          ],
          bottom: _selectedIndex != 1
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(1),
                  child: Container(height: 1, color: colors.outlineVariant),
                )
              : null,
        ),

        body: IndexedStack(
          index: _selectedIndex,
          children: [
            HomeTab(
              onOpenBrowse: () {
                setState(() {
                  _selectedIndex = 1;
                });
              },
            ),
            BrowseScreen(key: _browseKey),
            const SavedTab(),
            const ProfileTab(),
          ],
        ),

        bottomNavigationBar: Theme(
          data: theme.copyWith(
            splashFactory: NoSplash.splashFactory,
            highlightColor: AppColors.transparent,
            hoverColor: AppColors.transparent,
          ),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: colors.outlineVariant, width: 1),
              ),
            ),
            child: BottomNavigationBar(
              items: _items,
              currentIndex: _selectedIndex,
              onTap: (index) {
                if (index == 0 && _selectedIndex != 0) {
                  context.read<HomeCubit>().updateRandomOffers();
                }
                setState(() {
                  _selectedIndex = index;
                });
              },
              iconSize: 20.sp,
            ),
          ),
        ),
      ),
    );
  }
}
