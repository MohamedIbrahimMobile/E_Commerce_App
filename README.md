# Prime — E-Commerce Mobile App

<p align="center">
  <img src="assets/readme/logo.png" width="160" alt="Prime App Logo">
</p>

<h1 align="center">Prime</h1>

<p align="center">
  <strong>Your Style. Your Technology. Your Prime Experience.</strong>
</p>

<p align="center">
  A modern Flutter e-commerce application designed to deliver a smooth, intuitive, and convenient shopping experience.
</p>

---

## Overview

**Prime** is a modern e-commerce mobile application developed using Flutter and Dart. It offers a complete product discovery and shopping experience through a clean user interface, organized product browsing, detailed product pages, and convenient cart and wishlist management.

The application integrates with the Route Academy E-Commerce API to provide dynamic product data, authentication, and shopping functionality.

---

## Features

### Authentication & Account Management

- User registration and sign in.
- Forgot password functionality.
- Password reset code verification.
- Password reset.
- Persistent authentication session.
- Token-based authentication.

### Home & Product Discovery

- Dynamic home screen with products fetched from the API.
- Dedicated product sections:
  - Featured Products.
  - Special Offers.
  - Best Sellers.
  - Top Rated Products.
- Product cards displaying images, prices, discounts, and ratings.
- Easy navigation to product details.

### Browse & Search

- Browse products by categories.
- Explore available brands.
- Search products by title.
- Recent search history.
- Paginated product loading.

### Product Details

- Interactive product image gallery.
- Detailed product information and descriptions.
- Original and discounted prices.
- Discount percentage display.
- Customer ratings and reviews.
- Product stock information.
- Quantity selection.
- Add to Cart and Wishlist actions.

### Shopping Cart

- Add products to the shopping cart.
- Remove individual products.
- Increase or decrease product quantities.
- Clear the entire cart.
- Dynamic cart item count.
- Order summary with calculated totals.
- Synchronized cart state across the application.

### Wishlist

- Add products to saved items.
- Remove products from the wishlist.
- View and manage saved products.
- Filter saved items by shopping bag status.
- Synchronized wishlist state across the application.

### User Profile

- View account information.
- Edit profile details.
- Change account password.
- Access saved items.
- Sign out securely.

### UI & User Experience

- Modern and minimal user interface.
- Responsive layouts using Flutter ScreenUtil.
- Light and Dark themes.
- Material 3 design system.
- Reusable UI components.
- Centralized loading and error handling.
- Persistent local preferences.

---

## Screenshots

The application supports both Light and Dark themes. The following screenshots showcase the main application screens in both appearances.

### Light Theme

<p align="center">
  <img src="assets/readme/screenshots/light/home.png" width="230" alt="Home - Light Theme">
  <img src="assets/readme/screenshots/light/browse.png" width="230" alt="Browse - Light Theme">
  <img src="assets/readme/screenshots/light/product-details.png" width="230" alt="Product Details - Light Theme">
</p>

<p align="center">
  <img src="assets/readme/screenshots/light/shoping-bag.png" width="230" alt="Shopping Bag - Light Theme">
  <img src="assets/readme/screenshots/light/saved-items.png" width="230" alt="Saved Items - Light Theme">
  <img src="assets/readme/screenshots/light/profile.png" width="230" alt="Profile - Light Theme">
</p>

### Dark Theme

<p align="center">
  <img src="assets/readme/screenshots/dark/home.png" width="230" alt="Home - Dark Theme">
  <img src="assets/readme/screenshots/dark/browse.png" width="230" alt="Browse - Dark Theme">
  <img src="assets/readme/screenshots/dark/product-details.png" width="230" alt="Product Details - Dark Theme">
</p>

<p align="center">
  <img src="assets/readme/screenshots/dark/shopping-bag.png" width="230" alt="Shopping Bag - Dark Theme">
  <img src="assets/readme/screenshots/dark/saved-items.png" width="230" alt="Saved Items - Dark Theme">
  <img src="assets/readme/screenshots/dark/profile.png" width="230" alt="Profile - Dark Theme">
</p>

---

## Tech Stack

| Technology | Purpose |
| --- | --- |
| Flutter | Cross-platform mobile development |
| Dart | Application programming language |
| BLoC / Cubit | State management |
| Dio | REST API communication |
| GetIt | Dependency injection |
| SharedPreferences | Local data persistence |
| Flutter ScreenUtil | Responsive UI adaptation |

---

## Architecture

Prime follows **Clean Architecture** with a feature-first project structure to keep the codebase organized, maintainable, and scalable.

The application is divided into three main layers:

- **Data Layer:** Models, remote data sources, and repository implementations.
- **Domain Layer:** Entities, repository contracts, and use cases.
- **UI Layer:** Screens, reusable widgets, Cubits, and states.

This separation of concerns improves maintainability, testability, and makes the application easier to extend.

---

## API Integration

The application integrates with the **Route Academy E-Commerce API** for authentication, product data, categories, brands, cart, and wishlist operations.

**Base URL**

```text
https://ecommerce.routemisr.com/api/v1/
```

API requests are handled using Dio, with centralized configuration, authentication headers, and error handling.

---

## Localization

- Current application language: **English**.
- Arabic language is not currently supported.

---

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android emulator or physical Android device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/MohamedIbrahimMobile/E_Commerce_App.git
```

2. Navigate to the project directory:

```bash
cd E_Commerce_App
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

---

## Project Structure

```text
lib/
├── core/
│   ├── cache/
│   ├── di/
│   ├── network/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── home/
│   ├── browse/
│   ├── product_details/
│   ├── cart/
│   ├── saved/
│   ├── profile/
│   ├── catalog/
│   └── search/
│
└── main.dart
```

---

## Team & Contributors

Developed collaboratively by:

| Name | Role |
| --- | --- |
| **Ali Emad** | **Team Leader** |
| Mohamed Ibrahim Abdelhamid | Team Member |
| Youssef Mohamed Youssef Mohamed | Team Member |
| Adel Mostafa Adel Abdelrazek | Team Member |
| Youssef Mohamed Reda Mohamed | Team Member |
| Hagar Ragab El-Saeed Madin | Team Member |

---

## Future Enhancements

- Complete checkout process.
- Order creation and management.
- Shipping address management.
- Payment integration.
- Order history and tracking.

---

## Repository

<p align="center">
  <a href="https://github.com/MohamedIbrahimMobile/E_Commerce_App">
    GitHub Repository
  </a>
</p>

---

<p align="center">
  Built with Flutter 💙
</p>
