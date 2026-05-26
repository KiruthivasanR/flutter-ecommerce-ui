import 'dart:async';

import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_repository.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';
import '../utils/responsive.dart';
import '../widgets/common/empty_state.dart';
import '../widgets/common/shimmer_loader.dart';
import '../widgets/fashion/category_chips.dart';
import '../widgets/fashion/fashion_product_card.dart';
import '../widgets/fashion/fashion_search_bar.dart';
import '../widgets/fashion/floating_cart_button.dart';
import '../widgets/common/promo_banner_carousel.dart';

class FashionScreen extends StatefulWidget {
  const FashionScreen({super.key});

  @override
  State<FashionScreen> createState() => _FashionScreenState();
}

class _FashionScreenState extends State<FashionScreen>
    with SingleTickerProviderStateMixin {
  final ProductRepository _repository = const LocalProductRepository();
  bool _isLoading = true;
  String _selectedCategory = 'All';
  late AnimationController _gradientController;
  Timer? _loadTimer;

  @override
  void initState() {
    super.initState();
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _simulateLoad();
  }

  void _simulateLoad() {
    _loadTimer?.cancel();
    _loadTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  Future<void> _onRefresh() async {
    setState(() => _isLoading = true);
    _simulateLoad();
    await Future<void>.delayed(const Duration(milliseconds: 850));
  }

  @override
  void dispose() {
    _loadTimer?.cancel();
    _gradientController.dispose();
    super.dispose();
  }

  List<ProductModel> get _filteredProducts {
    final products = _repository.getFashionProducts();
    if (_selectedCategory == 'All') return products;
    return products
        .where((p) => p.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final columns = Responsive.gridColumns(context);

    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: AppColors.fashionSurface,
      ),
      child: Scaffold(
        backgroundColor: AppColors.fashionSurface,
        floatingActionButton: const FloatingCartButton(),
        body: RefreshIndicator(
          color: AppColors.fashionPrimary,
          onRefresh: _onRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              _buildAnimatedAppBar(context),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppConstants.spacingMd),
                    const FashionSearchBar(),
                    const SizedBox(height: AppConstants.spacingXl),
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: ProductGridShimmer(itemCount: 2, crossAxisCount: 1),
                      )
                    else ...[
                      PromoBannerCarousel(
                        banners: _repository.getFashionBanners(),
                        aspectRatio: Responsive.bannerAspectRatio(context),
                      ),
                      const SizedBox(height: AppConstants.spacingXl),
                      CategoryChips(
                        categories: _repository.getFashionCategories(),
                        onSelected: (cat) =>
                            setState(() => _selectedCategory = cat),
                      ),
                      const SizedBox(height: AppConstants.spacingXl),
                      _sectionHeader(context, 'Trending Now', 'See all'),
                      const SizedBox(height: AppConstants.spacingMd),
                      _buildTrendingList(context),
                      const SizedBox(height: AppConstants.spacingXl),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: padding),
                        child: _sectionHeader(
                          context,
                          'For You',
                          '${_filteredProducts.length} items',
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMd),
                    ],
                  ],
                ),
              ),
              if (!_isLoading)
                _filteredProducts.isEmpty
                    ? SliverFillRemaining(
                        child: EmptyState(
                          icon: Icons.inventory_2_outlined,
                          title: 'No products found',
                          subtitle: 'Try a different category',
                          actionLabel: 'Show All',
                          onAction: () =>
                              setState(() => _selectedCategory = 'All'),
                        ),
                      )
                    : SliverPadding(
                        padding: EdgeInsets.fromLTRB(padding, 0, padding, 100),
                        sliver: SliverGrid(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: Responsive.value(
                              context,
                              mobile: 0.68,
                              tablet: 0.72,
                            ),
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final product = _filteredProducts[index];
                              return FashionProductCard(
                                product: product,
                                animationIndex: index,
                              );
                            },
                            childCount: _filteredProducts.length,
                          ),
                        ),
                      ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: Responsive.value(context, mobile: 130, tablet: 150),
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.fashionGradientStart,
      flexibleSpace: AnimatedBuilder(
        animation: _gradientController,
        builder: (context, child) {
          return FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(
                      AppColors.fashionGradientStart,
                      AppColors.fashionGradientEnd,
                      _gradientController.value,
                    )!,
                    Color.lerp(
                      AppColors.fashionGradientEnd,
                      AppColors.fashionAccent,
                      _gradientController.value,
                    )!,
                  ],
                ),
              ),
              child: child,
            ),
          );
        },
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.spacingLg,
              AppConstants.spacingSm,
              AppConstants.spacingLg,
              0,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white.withValues(alpha: 0.25),
                  child: const Icon(Icons.person_rounded, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _greeting(),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'Hey, ${AppConstants.defaultUserName}! 👋',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none_rounded,
                      color: Colors.white),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border_rounded,
                      color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
      title: Text(
        AppConstants.fashionStoreName,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 16,
        ),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  Widget _sectionHeader(BuildContext context, String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingLg),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          Text(
            action,
            style: const TextStyle(
              color: AppColors.fashionPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingList(BuildContext context) {
    final trending = _repository.getFashionProducts().take(4).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth *
            Responsive.value(context, mobile: 0.42, tablet: 0.3);
        final listHeight = cardWidth * 1.45;

        return SizedBox(
          height: listHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingLg,
            ),
            itemCount: trending.length,
            separatorBuilder: (_, index) =>
                SizedBox(width: index == trending.length - 1 ? 0 : 12),
            itemBuilder: (_, index) {
              return SizedBox(
                width: cardWidth,
                child: FashionProductCard(
                  product: trending[index],
                  animationIndex: index,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
