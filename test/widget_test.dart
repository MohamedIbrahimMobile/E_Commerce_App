import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_cubit.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/cubit/home_cubit.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:e_commerce_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await configureDependencies();

    final browseCubit = getIt<BrowseCubit>();
    final homeCubit = getIt<HomeCubit>();
    final savedCubit = getIt<SavedCubit>();
    final cartCubit = getIt<CartCubit>();

    await tester.pumpWidget(
      MyApp(
        browseCubit: browseCubit,
        homeCubit: homeCubit,
        savedCubit: savedCubit,
        cartCubit: cartCubit,
        isLoggedIn: false,
      ),
    );
    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
