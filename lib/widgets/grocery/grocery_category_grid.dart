import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../utils/responsive.dart';

class GroceryCategoryGrid extends StatelessWidget {
  final List<CategoryModel> categories;

  const GroceryCategoryGrid({super.key, required this.categories});

  IconData _iconFor(String name) {
    return switch (name) {
      'nutrition' => Icons.local_florist_outlined,
      'egg' => Icons.egg_outlined,
      'cookie' => Icons.cookie_outlined,
      'local_cafe' => Icons.local_cafe_outlined,
      'bakery_dining' => Icons.bakery_dining_outlined,
      'eco' => Icons.eco_outlined,
      'set_meal' => Icons.set_meal_outlined,
      'ac_unit' => Icons.ac_unit_outlined,
      _ => Icons.category_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = Responsive.categoryColumns(context);
        const spacing = 12.0;
        final aspectRatio = Responsive.categoryChildAspectRatio(
          context,
          constraints.maxWidth,
        );

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: aspectRatio,
          ),
          itemBuilder: (_, index) {
            final cat = categories[index];
            return _CategoryTile(
              name: cat.name,
              icon: _iconFor(cat.iconName),
              color: Color(cat.colorValue),
              index: index,
            );
          },
        );
      },
    );
  }
}

class _CategoryTile extends StatefulWidget {
  final String name;
  final IconData icon;
  final Color color;
  final int index;

  const _CategoryTile({
    required this.name,
    required this.icon,
    required this.color,
    required this.index,
  });

  @override
  State<_CategoryTile> createState() => _CategoryTileState();
}

class _CategoryTileState extends State<_CategoryTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final iconSize = Responsive.value(context, mobile: 20.0, tablet: 24.0);
    final labelSize = Responsive.value(context, mobile: 10.0, tablet: 12.0);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + widget.index * 45),
      curve: Curves.easeOutBack,
      builder: (context, entry, child) =>
          Transform.scale(scale: entry, child: child),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: () {},
        child: AnimatedScale(
          scale: _pressed ? 0.94 : 1.0,
          duration: AppConstants.animFast,
          curve: Curves.easeOutCubic,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: widget.color.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.icon,
                            color: widget.color,
                            size: iconSize,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: labelSize,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
