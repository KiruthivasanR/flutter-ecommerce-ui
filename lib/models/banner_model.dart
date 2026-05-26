class BannerModel {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final int gradientStart;
  final int gradientEnd;

  const BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.gradientStart,
    required this.gradientEnd,
  });
}
