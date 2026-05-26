import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/sample_data.dart';
import '../../services/cart_service.dart';
import '../../utils/app_colors.dart';
import '../common/animated_cart_badge.dart';

class FloatingCartButton extends StatelessWidget {
  const FloatingCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartService>(
      builder: (context, cart, _) {
        final count = cart.countForStore(SampleData.fashionStore);
        return AnimatedCartBadge(
          count: count,
          badgeColor: AppColors.fashionAccent,
          child: FloatingActionButton.extended(
            onPressed: count > 0
                ? () => _showCartSnackBar(context, cart)
                : null,
            backgroundColor: AppColors.fashionPrimary,
            icon: const Icon(Icons.shopping_bag_rounded, color: Colors.white),
            label: Text(
              count > 0
                  ? '₹${cart.totalAmount.toStringAsFixed(0)}'
                  : 'Cart',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      },
    );
  }

  void _showCartSnackBar(BuildContext context, CartService cart) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        content: Text(
          '${cart.countForStore(SampleData.fashionStore)} items · ₹${cart.totalAmount.toStringAsFixed(0)}',
        ),
        action: SnackBarAction(
          label: 'Checkout',
          onPressed: () {},
        ),
      ),
    );
  }
}
