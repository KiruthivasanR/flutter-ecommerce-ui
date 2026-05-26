import 'package:flutter/material.dart';
import '../../models/product_model.dart';
import '../../utils/app_constants.dart';
import '../../utils/responsive.dart';
import 'frequently_bought_card.dart';
import 'grocery_section_header.dart';

class FrequentlyBoughtSection extends StatelessWidget {
  final List<ProductModel> products;

  const FrequentlyBoughtSection({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
          ),
          child: const GrocerySectionHeader(
            title: 'Frequently Bought',
            icon: Icons.bolt_rounded,
            trailing: 'See all',
          ),
        ),
        const SizedBox(height: AppConstants.spacingMd),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = constraints.maxWidth *
                Responsive.value(context, mobile: 0.42, tablet: 0.3);
            final cardHeight =
                Responsive.frequentlyBoughtCardHeight(cardWidth);

            return SizedBox(
              height: cardHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.horizontalPadding(context),
                ),
                itemCount: products.length,
                separatorBuilder: (_, index) => const SizedBox(width: 12),
                itemBuilder: (_, index) {
                  return SizedBox(
                    width: cardWidth,
                    height: cardHeight,
                    child: FrequentlyBoughtCard(
                      product: products[index],
                    ),
                  );
                },
              ),
            );
          },
        ),
        const SizedBox(height: AppConstants.spacingMd),
      ],
    );
  }
}
