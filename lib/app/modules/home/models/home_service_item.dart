class HomeServiceItem {
  const HomeServiceItem({
    required this.title,
    required this.routeTitle,
    this.iconPath,
    this.rasterIconPath,
  });

  final String title;
  final String routeTitle;
  final String? iconPath;
  final String? rasterIconPath;
}
