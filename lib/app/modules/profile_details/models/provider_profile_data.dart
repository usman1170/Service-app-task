class ProviderProfileData {
  const ProviderProfileData({
    required this.name,
    required this.avatarPath,
    required this.coverPath,
    required this.statusLabel,
    required this.address,
    required this.overallRating,
    required this.totalBookings,
    required this.servicesOffered,
    required this.about,
    required this.serviceTags,
    required this.serviceDescription,
    required this.staffCount,
    required this.reviewSummary,
    required this.reviewAvatars,
    required this.mediaPaths,
    required this.certificatePaths,
  });

  final String name;
  final String avatarPath;
  final String coverPath;
  final String statusLabel;
  final String address;
  final String overallRating;
  final String totalBookings;
  final String servicesOffered;
  final String about;
  final List<String> serviceTags;
  final String serviceDescription;
  final String staffCount;
  final String reviewSummary;
  final List<String> reviewAvatars;
  final List<String> mediaPaths;
  final List<String> certificatePaths;
}
