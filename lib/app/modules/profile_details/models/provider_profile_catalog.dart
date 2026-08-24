import '../../../../gen/assets.gen.dart';
import 'provider_profile_data.dart';

class ProviderProfileCatalog {
  ProviderProfileCatalog._();

  static final Map<String, ProviderProfileData> byName = {
    'Jonathan Ken': ProviderProfileData(
      name: 'Jonathan Davies',
      avatarPath: Assets.images.samDavies.path,
      coverPath: Assets.images.profileBg.path,
      statusLabel: 'Fully booked',
      address: 'Villa 27, Street 12, Al Barsha 2, Dubai',
      overallRating: '4.9',
      totalBookings: '10',
      servicesOffered: '3',
      about:
          'Hi, I’m Jonathan Davies - a professional home cleaner with over 4 years of experience delivering top-quality cleaning services across Dubai. Read more..',
      serviceTags: ['Cooking', 'Plumbing', 'Laundry'],
      serviceDescription:
          'Hi, I’m Jonathan Davies - a professional home cleaner with over 4 years of experience delivering top-quality cleaning services across Dubai.',
      staffCount: '12 staffs',
      reviewSummary: '(1,575 reviews)',
      reviewAvatars: [
        Assets.images.sarahMilner.path,
        Assets.images.elliotJames.path,
        Assets.images.janeMia.path,
      ],
      mediaPaths: [
        Assets.images.pv1.path,
        Assets.images.pv2.path,
        Assets.images.pv3.path,
      ],
      certificatePaths: [Assets.images.c1.path, Assets.images.c2.path],
    ),
    'Sam Davies': ProviderProfileData(
      name: 'Sam Davies',
      avatarPath: Assets.images.samDavies.path,
      coverPath: Assets.images.profileBg.path,
      statusLabel: 'Available',
      address: 'Office 18, Marina Walk, Dubai Marina, Dubai',
      overallRating: '4.8',
      totalBookings: '24',
      servicesOffered: '4',
      about:
          'Hi, I’m Sam Davies - a trusted home service provider focused on cooking, laundry, and day-to-day household support with a detail-oriented approach.',
      serviceTags: ['Cooking', 'Laundry', 'Logistics'],
      serviceDescription:
          'Hi, I’m Sam Davies - a trusted home service provider focused on cooking, laundry, and day-to-day household support with a detail-oriented approach.',
      staffCount: '8 staffs',
      reviewSummary: '(1,240 reviews)',
      reviewAvatars: [
        Assets.images.jonathanKen.path,
        Assets.images.sarahMilner.path,
        Assets.images.janeMia.path,
      ],
      mediaPaths: [
        Assets.images.pv1.path,
        Assets.images.pv2.path,
        Assets.images.pv3.path,
      ],
      certificatePaths: [Assets.images.c1.path, Assets.images.c2.path],
    ),
    'Sarah Milner': ProviderProfileData(
      name: 'Sarah Milner',
      avatarPath: Assets.images.sarahMilner.path,
      coverPath: Assets.images.profileBg.path,
      statusLabel: 'Available',
      address: 'Business Bay Tower 5, Dubai, UAE',
      overallRating: '4.7',
      totalBookings: '18',
      servicesOffered: '3',
      about:
          'Hi, I’m Sarah Milner - a multi-service professional helping homes with painting, logistics, and practical support services across the city.',
      serviceTags: ['Painting', 'Logistics', 'Laundry'],
      serviceDescription:
          'Hi, I’m Sarah Milner - a multi-service professional helping homes with painting, logistics, and practical support services across the city.',
      staffCount: '9 staffs',
      reviewSummary: '(1,406 reviews)',
      reviewAvatars: [
        Assets.images.samDavies.path,
        Assets.images.elliotJames.path,
        Assets.images.janeMia.path,
      ],
      mediaPaths: [
        Assets.images.pv1.path,
        Assets.images.pv2.path,
        Assets.images.pv3.path,
      ],
      certificatePaths: [Assets.images.c1.path, Assets.images.c2.path],
    ),
    'Elliot James': ProviderProfileData(
      name: 'Elliot James',
      avatarPath: Assets.images.elliotJames.path,
      coverPath: Assets.images.profileBg.path,
      statusLabel: 'Available',
      address: 'Jumeirah Village Circle, Dubai, UAE',
      overallRating: '4.5',
      totalBookings: '11',
      servicesOffered: '2',
      about:
          'Hi, I’m Elliot James - a reliable support professional known for quick home visits, practical service delivery, and steady customer satisfaction.',
      serviceTags: ['Cleaning', 'Cooking', 'Laundry'],
      serviceDescription:
          'Hi, I’m Elliot James - a reliable support professional known for quick home visits, practical service delivery, and steady customer satisfaction.',
      staffCount: '6 staffs',
      reviewSummary: '(1,108 reviews)',
      reviewAvatars: [
        Assets.images.samDavies.path,
        Assets.images.sarahMilner.path,
        Assets.images.janeMia.path,
      ],
      mediaPaths: [
        Assets.images.pv1.path,
        Assets.images.pv2.path,
        Assets.images.pv3.path,
      ],
      certificatePaths: [Assets.images.c1.path, Assets.images.c2.path],
    ),
    'Jane Mia': ProviderProfileData(
      name: 'Jane Mia',
      avatarPath: Assets.images.janeMia.path,
      coverPath: Assets.images.profileBg.path,
      statusLabel: 'Available',
      address: 'Al Wasl Road, Dubai, UAE',
      overallRating: '4.8',
      totalBookings: '16',
      servicesOffered: '3',
      about:
          'Hi, I’m Jane Mia - a professional home helper with experience in premium household support, daily routines, and high-standard client care.',
      serviceTags: ['Laundry', 'Cleaning', 'Cooking'],
      serviceDescription:
          'Hi, I’m Jane Mia - a professional home helper with experience in premium household support, daily routines, and high-standard client care.',
      staffCount: '7 staffs',
      reviewSummary: '(1,302 reviews)',
      reviewAvatars: [
        Assets.images.sarahMilner.path,
        Assets.images.samDavies.path,
        Assets.images.elliotJames.path,
      ],
      mediaPaths: [
        Assets.images.pv1.path,
        Assets.images.pv2.path,
        Assets.images.pv3.path,
      ],
      certificatePaths: [Assets.images.c1.path, Assets.images.c2.path],
    ),
  };
}
