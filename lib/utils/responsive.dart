import 'package:flutter/material.dart';
import 'app_constants.dart';

enum ScreenType { mobile, tablet, desktop }

/// Responsive layout helpers — avoids fixed pixel dimensions.
class Responsive {
  const Responsive._();

  static ScreenType screenTypeOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConstants.desktopBreakpoint) return ScreenType.desktop;
    if (width >= AppConstants.tabletBreakpoint) return ScreenType.tablet;
    return ScreenType.mobile;
  }

  static int gridColumns(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.mobile => AppConstants.mobileGridColumns,
      ScreenType.tablet => AppConstants.tabletGridColumns,
      ScreenType.desktop => AppConstants.desktopGridColumns,
    };
  }

  static int categoryColumns(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.mobile => 4,
      ScreenType.tablet => 6,
      ScreenType.desktop => 8,
    };
  }

  static double bannerAspectRatio(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.mobile => 2.35,
      ScreenType.tablet => 2.6,
      ScreenType.desktop => 2.8,
    };
  }

  static double horizontalPadding(BuildContext context) {
    return switch (screenTypeOf(context)) {
      ScreenType.mobile => AppConstants.spacingLg,
      ScreenType.tablet => AppConstants.spacingXl,
      ScreenType.desktop => AppConstants.spacingXxl,
    };
  }

  static double value(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return switch (screenTypeOf(context)) {
      ScreenType.mobile => mobile,
      ScreenType.tablet => tablet ?? mobile,
      ScreenType.desktop => desktop ?? tablet ?? mobile,
    };
  }

  static bool isMobile(BuildContext context) =>
      screenTypeOf(context) == ScreenType.mobile;

  /// Grid cell width/height — lower value = taller cells (more vertical space).
  static double categoryChildAspectRatio(
    BuildContext context,
    double gridWidth,
  ) {
    final columns = categoryColumns(context);
    const spacing = 12.0;
    final itemWidth =
        (gridWidth - spacing * (columns - 1)) / columns;
    final screenW = MediaQuery.sizeOf(context).width;
    // Taller cells on narrow phones so icon + label never clip.
    final heightFactor = screenW < 360
        ? 1.35
        : screenW < 400
            ? 1.28
            : 1.22;
    final itemHeight = itemWidth * heightFactor;
    return (itemWidth / itemHeight).clamp(0.68, 0.85);
  }

  /// Product grid — taller cards on small screens.
  static double groceryProductAspectRatio(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 360) return 0.56;
    if (w < 400) return 0.58;
    if (w < 600) return 0.62;
    return 0.70;
  }

  /// Bottom scroll inset: nav + floating cart + safe area.
  static double groceryScrollBottomPadding(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return bottom + 100 + 56;
  }

  /// Horizontal frequently-bought card height from width.
  static double frequentlyBoughtCardHeight(double cardWidth) {
    return cardWidth * 1.62;
  }
}
