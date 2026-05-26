import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../../services/cart_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../utils/responsive.dart';
import '../common/cached_product_image.dart';
import '../common/rating_stars.dart';

/// Horizontal card — fixed layout sections, no Expanded/Spacer overflow.
class FrequentlyBoughtCard extends StatelessWidget {
  final ProductModel product;

  const FrequentlyBoughtCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final labelSize = Responsive.value(context, mobile: 11.0, tablet: 12.0);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: Border.all(color: AppColors.divider.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: AppColors.groceryPrimary.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1.2,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: CachedProductImage(
                imageUrl: product.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: labelSize,
              fontWeight: FontWeight.w600,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 4),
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
          const SizedBox(height: 4),
          Row(
            children: [
              RatingStars(rating: product.rating, size: 11),
              const Spacer(),
              _CompactAddButton(product: product),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompactAddButton extends StatelessWidget {
  final ProductModel product;

  const _CompactAddButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartService>(
      builder: (context, cart, _) {
        final qty = cart.quantityOf(product.id);
        if (qty == 0) {
          return SizedBox(
            height: 26,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.groceryPrimary,
                side: const BorderSide(color: AppColors.groceryPrimary, width: 1.5),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              onPressed: () => cart.addItem(product),
              child: const Text(
                'ADD',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 10),
              ),
            ),
          );
        }
        return Container(
          height: 26,
          decoration: BoxDecoration(
            color: AppColors.groceryPrimary,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _QtyTap(icon: Icons.remove, onTap: () => cart.removeItem(product.id)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  '$qty',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
              _QtyTap(icon: Icons.add, onTap: () => cart.addItem(product)),
            ],
          ),
        );
      },
    );
  }
}

class _QtyTap extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyTap({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Icon(icon, color: Colors.white, size: 13),
      ),
    );
  }
}
