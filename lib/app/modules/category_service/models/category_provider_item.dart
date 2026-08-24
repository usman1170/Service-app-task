class CategoryProviderItem {
  const CategoryProviderItem({
    required this.name,
    required this.imagePath,
    required this.rating,
    required this.reviewCount,
    required this.pricePerHour,
    this.isSaved = false,
  });

  final String name;
  final String imagePath;
  final String rating;
  final String reviewCount;
  final String pricePerHour;
  final bool isSaved;
}
