import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';

class CategoryChips extends StatefulWidget {
  final List<CategoryModel> categories;
  final ValueChanged<String>? onSelected;

  const CategoryChips({
    super.key,
    required this.categories,
    this.onSelected,
  });

  @override
  State<CategoryChips> createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<CategoryChips> {
  int _selected = 0;

  IconData _iconFor(String name) {
    return switch (name) {
      'grid_view' => Icons.grid_view_rounded,
      'sports_soccer' => Icons.sports_soccer_rounded,
      'checkroom' => Icons.checkroom_rounded,
      'shopping_bag' => Icons.shopping_bag_rounded,
      'watch' => Icons.watch_rounded,
      'diamond' => Icons.diamond_rounded,
      _ => Icons.category_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingLg,
        ),
        itemCount: widget.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, index) {
          final cat = widget.categories[index];
          final selected = index == _selected;
          final color = Color(cat.colorValue);

          return AnimatedContainer(
            duration: AppConstants.animFast,
            child: FilterChip(
              selected: selected,
              showCheckmark: false,
              avatar: Icon(
                _iconFor(cat.iconName),
                size: 16,
                color: selected ? Colors.white : color,
              ),
              label: Text(cat.name),
              labelStyle: TextStyle(
                color: selected ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              backgroundColor: Colors.white,
              selectedColor: color,
              side: BorderSide(
                color: selected ? color : AppColors.divider,
              ),
              onSelected: (_) {
                setState(() => _selected = index);
                widget.onSelected?.call(cat.name);
              },
            ),
          );
        },
      ),
    );
  }
}
