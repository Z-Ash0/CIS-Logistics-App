import 'package:flutter/material.dart';

//* Screen
extension ScreenSizes on BuildContext {
  double get screenHeight => MediaQuery.sizeOf(this).height;
  double get screenWidth => MediaQuery.sizeOf(this).width;

  // Clamped to a phone-like range so sizes don't collapse in short windows
  // (landscape foldables, split screen) or balloon on tall tablets.
  double setBasedOnScreenHeight(double value) =>
      screenHeight.clamp(600.0, 900.0) * value;

  double setBasedOnScreenWidth(double value) => screenWidth * value;
}

//* Navigation
extension NavigationExtension on BuildContext {
  Future<T?> navigateTo<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamed<T>(this, routeName, arguments: arguments);
  }

  Future<T?> navigateAndRemoveUntil<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      this,
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  void pop<T extends Object?>([T? result]) {
    Navigator.pop<T>(this, result);
  }
}

//* String
extension StringExtension on String? {
  bool isNullOrEmpty() {
    return this == null || this!.isEmpty;
  }
}
