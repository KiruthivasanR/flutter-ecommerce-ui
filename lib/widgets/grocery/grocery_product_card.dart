import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../../services/cart_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../utils/responsive.dart';
import '../common/cached_product_image.dart';
import '../common/discount_badge.dart';
import '../common/staggered_animation.dart';

class GroceryProductCard extends StatelessWidget {
  final ProductModel product;
  final int animationIndex;

  const GroceryProductCard({
    super.key,
    required this.product,
    this.animationIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    final titleSize = Responsive.value(context, mobile: 11.0, tablet: 12.0);
    const bottomBlockHeight = 78.0;

    return StaggeredAnimation(
      index: animationIndex,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.groceryCard,
          borderRadius: BorderRadius.circular(AppConstants.radiusSm),
          border: Border.all(color: AppColors.divider.withValues(alpha: 0.6)),
          boxShadow: [
            BoxShadow(
              color: AppColors.groceryPrimary.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: CachedProductImage(
                        imageUrl: product.image,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  if (product.hasDiscount)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: DiscountBadge(
                        discount: product.discount,
                        backgroundColor: AppColors.grocerySecondary,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: bottomBlockHeight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: titleSize,
                          fontWeight: FontWeight.w600,
                          height: 1.15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product.formattedPrice,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: AppColors.groceryDark,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 28,
                      width: double.infinity,
                      child: _GroceryAddButton(product: product),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GroceryAddButton extends StatelessWidget {
  final ProductModel product;

  const _GroceryAddButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartService>(
      builder: (context, cart, _) {
        final qty = cart.quantityOf(product.id);
        return qty == 0
            ? OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.groceryPrimary,
                  side: const BorderSide(color: AppColors.groceryPrimary),
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => cart.addItem(product),
                child: const Text(
                  'ADD',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
                ),
              )
            : DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.groceryPrimary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _QtyBtn(
                      icon: Icons.remove,
                      onTap: () => cart.removeItem(product.id),
                    ),
                    Text(
                      '$qty',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    _QtyBtn(
                      icon: Icons.add,
                      onTap: () => cart.addItem(product),
                    ),
                  ],
                ),
              );
      },
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Icon(icon, color: Colors.white, size: 15),
      ),
    );
  }
}
