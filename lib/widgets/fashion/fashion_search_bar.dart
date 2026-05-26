import 'package:flutter/material.dart';
import '../../utils/app_constants.dart';
import '../common/glass_container.dart';

class FashionSearchBar extends StatelessWidget {
  const FashionSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingLg),
      child: GlassContainer(
        borderRadius: AppConstants.radiusXl,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              color: Colors.white.withValues(alpha: 0.85),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search brands, styles...',
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            Icon(
              Icons.tune_rounded,
              color: Colors.white.withValues(alpha: 0.85),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
