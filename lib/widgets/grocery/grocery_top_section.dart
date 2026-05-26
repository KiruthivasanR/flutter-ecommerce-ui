import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import 'grocery_premium_header.dart';
import 'grocery_search_bar.dart';

/// Header + search stacked with correct spacing — prevents overlap.
class GroceryTopSection extends StatelessWidget {
  final String location;
  final String etaLabel;

  const GroceryTopSection({
    super.key,
    required this.location,
    this.etaLabel = '10–12 min',
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.grocerySurface,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GroceryPremiumHeader(location: location, etaLabel: etaLabel),
          const SizedBox(height: AppConstants.spacingMd),
          const GrocerySearchBar(),
          const SizedBox(height: AppConstants.spacingLg),
        ],
      ),
    );
  }
}
