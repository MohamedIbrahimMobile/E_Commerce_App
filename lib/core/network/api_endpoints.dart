class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://ecommerce.routemisr.com/api/v1/';

  // Auth
  static const String signUp = 'auth/signup';
  static const String signIn = 'auth/signin';
  static const String forgotPassword = 'auth/forgotPasswords';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String resetPassword = 'auth/resetPassword';
  static const String verifyToken = 'auth/verifyToken';

  // Profile
  static const String getMe = 'users/getMe';
  static const String updateMe = 'users/updateMe/';
  static const String changeMyPassword = 'users/changeMyPassword';

  // Products
  static const String products = 'products';

  // Browse
  static const String categories = 'categories';
  static const String brands = 'brands';

  // Wishlist / Saved
  static const String wishlist = 'wishlist';

  // Cart
  static const String cart = 'cart';
}
