import 'package:e_commerce_app/core/theme/cubit/theme_cubit.dart';
import 'package:e_commerce_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:e_commerce_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/forgot_password_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/reset_password_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/sign_in_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/sign_out_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/sign_up_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/verify_reset_code_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/verify_token_use_case.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/catalog/data/data_sources/catalog_remote_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:e_commerce_app/features/catalog/domain/use_cases/get_catalog_products_use_case.dart';
import 'package:e_commerce_app/features/catalog/ui/cubit/catalog_cubit.dart';
import 'package:e_commerce_app/features/home/home_tab/data/data_sources/home_remote_data_source.dart';
import 'package:e_commerce_app/features/home/home_tab/data/repositories/home_repository_impl.dart';
import 'package:e_commerce_app/features/home/home_tab/domain/repositories/home_repository.dart';
import 'package:e_commerce_app/features/home/home_tab/domain/use_cases/get_home_products_use_case.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/cubit/home_cubit.dart';
import 'package:e_commerce_app/features/product_details/data/data_sources/product_details_remote_data_source.dart';
import 'package:e_commerce_app/features/product_details/data/repositories/product_details_repository_impl.dart';
import 'package:e_commerce_app/features/product_details/domain/repositories/product_details_repository.dart';
import 'package:e_commerce_app/features/product_details/domain/use_cases/get_product_details_use_case.dart';
import 'package:e_commerce_app/features/product_details/ui/cubit/product_details_cubit.dart';
import 'package:e_commerce_app/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:e_commerce_app/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:e_commerce_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:e_commerce_app/features/profile/domain/use_cases/change_password_use_case.dart';
import 'package:e_commerce_app/features/profile/domain/use_cases/get_profile_use_case.dart';
import 'package:e_commerce_app/features/profile/domain/use_cases/update_profile_use_case.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_cubit.dart';
import 'package:e_commerce_app/features/search/data/data_sources/search_remote_data_source.dart';
import 'package:e_commerce_app/features/search/data/repositories/search_repository_impl.dart';
import 'package:e_commerce_app/features/search/domain/repositories/search_repository.dart';
import 'package:e_commerce_app/features/search/domain/use_cases/search_products_use_case.dart';
import 'package:e_commerce_app/features/search/ui/cubit/search_cubit.dart';
import 'package:e_commerce_app/features/saved/data/data_sources/saved_remote_data_source.dart';
import 'package:e_commerce_app/features/saved/data/repositories/saved_repository_impl.dart';
import 'package:e_commerce_app/features/saved/domain/repositories/saved_repository.dart';
import 'package:e_commerce_app/features/saved/domain/use_cases/add_to_wishlist_use_case.dart';
import 'package:e_commerce_app/features/saved/domain/use_cases/get_wishlist_use_case.dart';
import 'package:e_commerce_app/features/saved/domain/use_cases/remove_from_wishlist_use_case.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:e_commerce_app/features/cart/data/data_sources/cart_remote_data_source.dart';
import 'package:e_commerce_app/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:e_commerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:e_commerce_app/features/cart/domain/use_cases/add_to_cart_use_case.dart';
import 'package:e_commerce_app/features/cart/domain/use_cases/clear_cart_use_case.dart';
import 'package:e_commerce_app/features/cart/domain/use_cases/get_cart_use_case.dart';
import 'package:e_commerce_app/features/cart/domain/use_cases/remove_from_cart_use_case.dart';
import 'package:e_commerce_app/features/cart/domain/use_cases/update_cart_quantity_use_case.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:get_it/get_it.dart';

import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';
import 'package:e_commerce_app/core/network/api_service.dart';

import 'package:e_commerce_app/features/browse/data/data_sources/browse_remote_data_source.dart';
import 'package:e_commerce_app/features/browse/data/repositories/browse_repository_impl.dart';
import 'package:e_commerce_app/features/browse/domain/repositories/browse_repository.dart';
import 'package:e_commerce_app/features/browse/domain/use_cases/get_brands_use_case.dart';
import 'package:e_commerce_app/features/browse/domain/use_cases/get_categories_use_case.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_cubit.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  getIt.registerLazySingleton<SharedPrefsUtils>(() => SharedPrefsUtils());

  getIt.registerFactory<ThemeCubit>(
    () => ThemeCubit(getIt<SharedPrefsUtils>()),
  );

  getIt.registerLazySingleton<ApiService>(
    () => ApiService(getIt<SharedPrefsUtils>()),
  );

  // Profile
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      getIt<ProfileRemoteDataSource>(),
      getIt<SharedPrefsUtils>(),
    ),
  );

  getIt.registerLazySingleton<GetProfileUseCase>(
    () => GetProfileUseCase(getIt<ProfileRepository>()),
  );

  getIt.registerLazySingleton<UpdateProfileUseCase>(
    () => UpdateProfileUseCase(getIt<ProfileRepository>()),
  );

  getIt.registerLazySingleton<ChangePasswordUseCase>(
    () => ChangePasswordUseCase(getIt<ProfileRepository>()),
  );

  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      getProfileUseCase: getIt<GetProfileUseCase>(),
      updateProfileUseCase: getIt<UpdateProfileUseCase>(),
      changePasswordUseCase: getIt<ChangePasswordUseCase>(),
    ),
  );

  // Browse
  getIt.registerLazySingleton<BrowseRemoteDataSource>(
    () => BrowseRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<BrowseRepository>(
    () => BrowseRepositoryImpl(getIt<BrowseRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(getIt<BrowseRepository>()),
  );

  getIt.registerLazySingleton<GetBrandsUseCase>(
    () => GetBrandsUseCase(getIt<BrowseRepository>()),
  );

  getIt.registerFactory<BrowseCubit>(
    () => BrowseCubit(getIt<GetCategoriesUseCase>(), getIt<GetBrandsUseCase>()),
  );

  // Home
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt<HomeRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetHomeProductsUseCase>(
    () => GetHomeProductsUseCase(getIt<HomeRepository>()),
  );

  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(getIt<GetHomeProductsUseCase>()),
  );

  // Catalog
  getIt.registerLazySingleton<CatalogRemoteDataSource>(
    () => CatalogRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<CatalogRepository>(
    () => CatalogRepositoryImpl(getIt<CatalogRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetCatalogProductsUseCase>(
    () => GetCatalogProductsUseCase(getIt<CatalogRepository>()),
  );

  getIt.registerFactory<CatalogCubit>(
    () => CatalogCubit(getIt<GetCatalogProductsUseCase>()),
  );

  // Search
  getIt.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(getIt<SearchRemoteDataSource>()),
  );

  getIt.registerLazySingleton<SearchProductsUseCase>(
    () => SearchProductsUseCase(getIt<SearchRepository>()),
  );

  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(getIt<SearchProductsUseCase>()),
  );

  // Saved / Wishlist
  getIt.registerLazySingleton<SavedRemoteDataSource>(
    () => SavedRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<SavedRepository>(
    () => SavedRepositoryImpl(getIt<SavedRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetWishlistUseCase>(
    () => GetWishlistUseCase(getIt<SavedRepository>()),
  );

  getIt.registerLazySingleton<AddToWishlistUseCase>(
    () => AddToWishlistUseCase(getIt<SavedRepository>()),
  );

  getIt.registerLazySingleton<RemoveFromWishlistUseCase>(
    () => RemoveFromWishlistUseCase(getIt<SavedRepository>()),
  );

  getIt.registerFactory<SavedCubit>(
    () => SavedCubit(
      getWishlistUseCase: getIt<GetWishlistUseCase>(),
      addToWishlistUseCase: getIt<AddToWishlistUseCase>(),
      removeFromWishlistUseCase: getIt<RemoveFromWishlistUseCase>(),
    ),
  );

  // Cart
  getIt.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(getIt<CartRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetCartUseCase>(
    () => GetCartUseCase(getIt<CartRepository>()),
  );

  getIt.registerLazySingleton<AddToCartUseCase>(
    () => AddToCartUseCase(getIt<CartRepository>()),
  );

  getIt.registerLazySingleton<UpdateCartQuantityUseCase>(
    () => UpdateCartQuantityUseCase(getIt<CartRepository>()),
  );

  getIt.registerLazySingleton<RemoveFromCartUseCase>(
    () => RemoveFromCartUseCase(getIt<CartRepository>()),
  );

  getIt.registerLazySingleton<ClearCartUseCase>(
    () => ClearCartUseCase(getIt<CartRepository>()),
  );

  getIt.registerLazySingleton<CartCubit>(
    () => CartCubit(
      getCartUseCase: getIt<GetCartUseCase>(),
      addToCartUseCase: getIt<AddToCartUseCase>(),
      updateCartQuantityUseCase: getIt<UpdateCartQuantityUseCase>(),
      removeFromCartUseCase: getIt<RemoveFromCartUseCase>(),
      clearCartUseCase: getIt<ClearCartUseCase>(),
    ),
  );

  // Product Details
  getIt.registerLazySingleton<ProductDetailsRemoteDataSource>(
    () => ProductDetailsRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<ProductDetailsRepository>(
    () => ProductDetailsRepositoryImpl(getIt<ProductDetailsRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetProductDetailsUseCase>(
    () => GetProductDetailsUseCase(getIt<ProductDetailsRepository>()),
  );

  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(
      getProductDetailsUseCase: getIt<GetProductDetailsUseCase>(),
    ),
  );

  // Auth
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
      getIt<SharedPrefsUtils>(),
    ),
  );

  getIt.registerLazySingleton<SignUpUseCase>(
    () => SignUpUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SignInUseCase>(
    () => SignInUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<ForgotPasswordUseCase>(
    () => ForgotPasswordUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<VerifyResetCodeUseCase>(
    () => VerifyResetCodeUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<ResetPasswordUseCase>(
    () => ResetPasswordUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<VerifyTokenUseCase>(
    () => VerifyTokenUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(getIt<AuthRepository>()),
  );

  getIt.registerFactory(
    () => AuthCubit(
      signUpUseCase: getIt(),
      signInUseCase: getIt(),
      forgotPasswordUseCase: getIt(),
      verifyResetCodeUseCase: getIt(),
      resetPasswordUseCase: getIt(),
      verifyTokenUseCase: getIt(),
      signOutUseCase: getIt(),
      cartCubit: getIt<CartCubit>(),
    ),
  );
}
