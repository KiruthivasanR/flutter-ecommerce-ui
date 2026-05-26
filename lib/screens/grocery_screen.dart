import 'dart:async';

import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../services/product_repository.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';
import '../utils/responsive.dart';
import '../widgets/common/empty_state.dart';
import '../widgets/common/floating_glass_cart_bar.dart';
import '../widgets/common/promo_banner_carousel.dart';
import '../widgets/common/shimmer_loader.dart';
import '../widgets/grocery/frequently_bought_section.dart';
import '../widgets/grocery/grocery_category_grid.dart';
import '../widgets/grocery/grocery_product_card.dart';
import '../widgets/grocery/grocery_section_header.dart';
import '../widgets/grocery/grocery_top_section.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key});

  @override
  State<GroceryScreen> createState() => _GroceryScreenState();
}

class _GroceryScreenState extends State<GroceryScreen> {
  final ProductRepository _repository = const LocalProductRepository();
  bool _isLoading = true;
  Timer? _loadTimer;

  @override
  void initState() {
    super.initState();
    _simulateLoad();
  }

  void _simulateLoad() {
    _loadTimer?.cancel();
    _loadTimer = Timer(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  void dispose() {
    _loadTimer?.cancel();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    setState(() => _isLoading = true);
    _simulateLoad();
    await Future<void>.delayed(const Duration(milliseconds: 650));
  }


  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final columns = Responsive.gridColumns(context);
    final products = _repository.getGroceryProducts();
    final bottomPad = Responsive.groceryScrollBottomPadding(context);

    return Scaffold(
      backgroundColor: AppColors.grocerySurface,
      body: Stack(
        fit: StackFit.expand,
        children: [
          RefreshIndicator(
            color: AppColors.groceryPrimary,
            onRefresh: _onRefresh,
            edgeOffset: MediaQuery.paddingOf(context).top,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: GroceryTopSection(
                    location: AppConstants.defaultLocation,
                    etaLabel: '10–12 min',
                  ),
                ),
                if (_isLoading)
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    sliver: const SliverToBoxAdapter(
                      child: ProductGridShimmer(itemCount: 4),
                    ),
                  )
                else ...[
                  SliverToBoxAdapter(
                    child: PromoBannerCarousel(
                      banners: _repository.getGroceryBanners(),
                      aspectRatio: Responsive.bannerAspectRatio(context),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      padding,
                      AppConstants.spacingXxl,
                      padding,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const GrocerySectionHeader(
                            title: 'Shop by Category',
                            trailingWidget: _ExpressChip(),
                          ),
                          const SizedBox(height: AppConstants.spacingLg),
                          GroceryCategoryGrid(
                            categories: _repository.getGroceryCategories(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (!_isLoading) ...[
                  SliverToBoxAdapter(
                    child: FrequentlyBoughtSection(
                      products: _repository.getFrequentlyBought(),
                    ),
                  ),
                  if (products.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyState(
                        icon: Icons.shopping_basket_outlined,
                        title: 'Shelf is empty',
                        subtitle: 'Check back soon for fresh items',
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        padding,
                        AppConstants.spacingXxl,
                        padding,
                        bottomPad,
                      ),
                      sliver: SliverMainAxisGroup(
                        slivers: [
                          const SliverToBoxAdapter(
                            child: GrocerySectionHeader(title: 'All Products'),
                          ),
                          const SliverToBoxAdapter(
                            child: SizedBox(height: AppConstants.spacingLg),
                          ),
                          SliverGrid(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio:
                                  Responsive.groceryProductAspectRatio(context),
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => GroceryProductCard(
                                product: products[index],
                                animationIndex: index,
                              ),
                              childCount: products.length,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingGlassCartBar(
              storeType: SampleData.groceryStore,
              gradientColors: [
                AppColors.groceryPrimary,
                AppColors.grocerySecondary,
              ],
              accentColor: AppColors.groceryPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpressChip extends StatelessWidget {
  const _ExpressChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.grocerySecondary.withValues(alpha: 0.15),
            AppColors.groceryPrimary.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.grocerySecondary.withValues(alpha: 0.35),
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_shipping_rounded,
              size: 14, color: AppColors.grocerySecondary),
          SizedBox(width: 4),
          Text(
            'Express',
            style: TextStyle(
              color: AppColors.grocerySecondary,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
