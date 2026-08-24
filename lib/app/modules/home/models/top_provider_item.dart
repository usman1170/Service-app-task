class TopProviderItem {
  const TopProviderItem({
    required this.name,
    required this.imagePath,
    required this.categories,
    required this.rating,
    this.isSaved = false,
  });

  final String name;
  final String imagePath;
  final String categories;
  final String rating;
  final bool isSaved;
}
