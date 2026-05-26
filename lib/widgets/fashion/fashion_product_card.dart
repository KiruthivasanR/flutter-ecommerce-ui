import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../../services/cart_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../utils/page_transitions.dart';
import '../../screens/product_detail_screen.dart';
import '../common/cached_product_image.dart';
import '../common/discount_badge.dart';
import '../common/rating_stars.dart';
import '../common/staggered_animation.dart';

class FashionProductCard extends StatefulWidget {
  final ProductModel product;
  final int animationIndex;

  const FashionProductCard({
    super.key,
    required this.product,
    this.animationIndex = 0,
  });

  @override
  State<FashionProductCard> createState() => _FashionProductCardState();
}

class _FashionProductCardState extends State<FashionProductCard> {
  late bool _favorite;

  @override
  void initState() {
    super.initState();
    _favorite = widget.product.isFavorite;
  }

  void _openDetail() {
    Navigator.of(context).push(
      FadeSlidePageRoute(
        page: ProductDetailScreen(product: widget.product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StaggeredAnimation(
      index: widget.animationIndex,
      child: GestureDetector(
        onTap: _openDetail,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.fashionCard,
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            boxShadow: [
              BoxShadow(
                color: AppColors.fashionPrimary.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Stack(
                  children: [
                    Hero(
                      tag: 'product_${widget.product.id}',
                      child: CachedProductImage(
                        imageUrl: widget.product.image,
                        width: double.infinity,
                        height: double.infinity,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(AppConstants.radiusMd),
                        ),
                      ),
                    ),
                    if (widget.product.hasDiscount)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: DiscountBadge(discount: widget.product.discount),
                      ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: _FavoriteButton(
                        isFavorite: _favorite,
                        onTap: () => setState(() => _favorite = !_favorite),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 13,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            widget.product.formattedPrice,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: AppColors.fashionPrimary,
                            ),
                          ),
                          if (widget.product.hasDiscount) ...[
                            const SizedBox(width: 4),
                            Text(
                              widget.product.formattedOriginalPrice,
                              style: const TextStyle(
                                fontSize: 11,
                                decoration: TextDecoration.lineThrough,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          RatingStars(rating: widget.product.rating, size: 13),
                          const Spacer(),
                          _AddToCartButton(product: widget.product),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _FavoriteButton({required this.isFavorite, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.animFast,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
            ),
          ],
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 18,
          color: isFavorite ? AppColors.error : AppColors.textMuted,
        ),
      ),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  final ProductModel product;

  const _AddToCartButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartService>(
      builder: (context, cart, _) {
        final qty = cart.quantityOf(product.id);
        return AnimatedContainer(
          duration: AppConstants.animFast,
          child: qty == 0
              ? _CartIconButton(
                  icon: Icons.add_shopping_cart_rounded,
                  onTap: () => cart.addItem(product),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _CartIconButton(
                      icon: Icons.remove,
                      onTap: () => cart.removeItem(product.id),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        '$qty',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    _CartIconButton(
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

class _CartIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CartIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.fashionPrimary,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
      ),
    );
  }
}
