# Ecomm Flutter App

A modern Flutter e-commerce application built with clean architecture, Riverpod state management, Firebase authentication, Hive local storage, and GoRouter navigation.

## Overview

This project focuses on a responsive shopping experience across mobile and tablet devices. The app currently includes:

- splash screen flow
- login and register screens
- responsive product listing grid
- product detail screen
- cart screen with quantity controls
- profile screen
- edit profile screen
- reusable core widgets and theme setup
- GoRouter-based navigation

## Tech Stack

- Flutter
- Riverpod
- GoRouter
- Firebase Auth
- Cloud Firestore
- Hive
- Freezed
- JSON Serializable
- Flutter ScreenUtil
- Cached Network Image

## Project Structure

```text
lib/
├── core/
│   ├── route/
│   ├── storage/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── auth/
│   ├── cart/
│   ├── products/
│   ├── profile/
│   └── shared/
├── app.dart
└── main.dart
```

## Features

### Authentication

- login with Firebase Auth
- register new account
- cached session restore on app launch
- login-required dialog for guarded features

### Products

- responsive product grid
- search products by name
- product detail screen
- add to cart from detail screen

### Cart

- fetch cart items from local storage
- update quantity
- delete item
- clear cart
- responsive summary section

### Profile

- fetch current user profile
- edit profile information
- logout support

## Routing

Navigation is managed with `GoRouter`.

Current routes include:

- `/` -> splash screen
- `/home` -> home tab screen
- `/login` -> login screen
- `/register` -> register screen
- `/product-detail` -> product detail screen
- `/edit-profile` -> edit profile screen

## Responsive UI

The UI is built to work across phone and tablet layouts using:

- `flutter_screenutil` for scalable sizing and text
- breakpoint-based grid layouts
- reusable widgets for consistent spacing and controls

## Assets

The project currently uses:

- `assets/app_icon.png`
- `assets/app_logo.png`

## Launcher Icon Setup

Launcher icon generation is configured with `flutter_launcher_icons`.

Run:

```bash
flutter pub get
dart run flutter_launcher_icons
```

## Getting Started

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd ecomm
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

This project uses Firebase. Make sure your Firebase configuration files are correctly added for the platforms you want to run.

### 4. Run the app

```bash
flutter run
```

## Development Notes

- state is organized feature-wise
- reusable widgets live in `lib/core/widgets`
- route setup lives in `lib/core/route`
- theming is centralized in `lib/core/theme`

## Roadmap Ideas

- checkout flow
- order history
- favorites or wishlist
- profile image upload
- payment integration
- push notifications

## License

This project is for learning and development use unless you add your own license.
