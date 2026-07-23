class BannerEntity {
  final String id;
  final String imageUrl;
  final String? targetUrl;

  const BannerEntity({
    required this.id,
    required this.imageUrl,
    this.targetUrl,
  });
}
