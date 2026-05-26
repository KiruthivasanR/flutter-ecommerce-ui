import 'dart:async';

import 'package:flutter/material.dart';
import '../../models/banner_model.dart';
import '../../utils/app_constants.dart';
import '../../utils/responsive.dart';
import 'cached_product_image.dart';

/// Auto-sliding promo banners — uses [AspectRatio], no fixed heights.
class PromoBannerCarousel extends StatefulWidget {
  final List<BannerModel> banners;
  final double aspectRatio;

  const PromoBannerCarousel({
    super.key,
    required this.banners,
    this.aspectRatio = 2.35,
  });

  @override
  State<PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<PromoBannerCarousel> {
  late final PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer?.cancel();
    _timer = Timer.periodic(AppConstants.bannerInterval, (_) {
      if (!mounted || widget.banners.length < 2) return;
      final next = (_currentPage + 1) % widget.banners.length;
      _pageController.animateToPage(
        next,
        duration: AppConstants.animNormal,
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) return const SizedBox.shrink();

    final horizontalPad = Responsive.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPad * 0.5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: widget.aspectRatio,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemCount: widget.banners.length,
              itemBuilder: (_, index) {
                final banner = widget.banners[index];
                return AnimatedScale(
                  scale: _currentPage == index ? 1.0 : 0.96,
                  duration: AppConstants.animNormal,
                  curve: Curves.easeOutCubic,
                  child: _BannerCard(
                    banner: banner,
                    isActive: _currentPage == index,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppConstants.spacingSm),
          _PageIndicators(
            count: widget.banners.length,
            current: _currentPage,
            banners: widget.banners,
          ),
        ],
      ),
    );
  }
}

class _PageIndicators extends StatelessWidget {
  final int count;
  final int current;
  final List<BannerModel> banners;

  const _PageIndicators({
    required this.count,
    required this.current,
    required this.banners,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == current;
        return AnimatedContainer(
          duration: AppConstants.animFast,
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 22 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: active
                ? Color(banners[i].gradientStart)
                : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class _BannerCard extends StatelessWidget {
  final BannerModel banner;
  final bool isActive;

  const _BannerCard({
    required this.banner,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 360;
    final titleSize = Responsive.value(context, mobile: compact ? 17.0 : 20.0, tablet: 24.0);
    final subtitleSize = Responsive.value(context, mobile: compact ? 11.0 : 13.0, tablet: 15.0);
    final contentPad = Responsive.value(context, mobile: 14.0, tablet: 20.0);

    return AnimatedContainer(
      duration: AppConstants.animNormal,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(banner.gradientStart),
            Color(banner.gradientEnd),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Color(banner.gradientStart).withValues(alpha: isActive ? 0.35 : 0.2),
            blurRadius: isActive ? 14 : 8,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: CachedProductImage(
                imageUrl: banner.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [
                      Color(banner.gradientStart).withValues(alpha: 0.88),
                      Color(banner.gradientStart).withValues(alpha: 0.45),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
            Positioned(
              left: contentPad,
              right: contentPad,
              bottom: contentPad,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    banner.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: titleSize,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                  SizedBox(height: compact ? 2 : 4),
                  Text(
                    banner.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: subtitleSize,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: compact ? 6 : 10),
                  _ShopNowChip(compact: compact),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShopNowChip extends StatelessWidget {
  final bool compact;

  const _ShopNowChip({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 14,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
      ),
      child: Text(
        'Shop Now →',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: compact ? 10 : 12,
        ),
      ),
    );
  }
}
