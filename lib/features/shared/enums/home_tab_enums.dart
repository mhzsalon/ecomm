import 'package:ecomm/features/cart/presentation/screens/cart_screen.dart';
import 'package:ecomm/features/products/presentation/screens/products_screen.dart';
import 'package:ecomm/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';

enum HomeTabEnums {
  home,
  cart,
  profile;

  /// Returns the title of the tab.
  String get title {
    switch (this) {
      case HomeTabEnums.home:
        return 'Home';
      case HomeTabEnums.cart:
        return 'Cart';
      case HomeTabEnums.profile:
        return 'Profile';
    }
  }

  IconData get icon {
    switch (this) {
      case HomeTabEnums.home:
        return Icons.home_rounded;
      case HomeTabEnums.cart:
        return Icons.shopping_cart;
      case HomeTabEnums.profile:
        return Icons.person;
    }
  }

  Widget get screen {
    switch (this) {
      case HomeTabEnums.home:
        return ProductsScreen();
      case HomeTabEnums.cart:
        return CartScreen();
      case HomeTabEnums.profile:
        return ProfileScreen();
    }
  }
}
