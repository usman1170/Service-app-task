import 'package:get/get.dart';

import '../models/provider_profile_catalog.dart';
import '../models/provider_profile_data.dart';

class ProfileDetailsController extends GetxController {
  late final Rx<ProviderProfileData> profile;
  late final RxString providerKey;

  @override
  void onInit() {
    super.onInit();
    final String providerName = (Get.arguments as String?) ?? 'Jonathan Ken';
    providerKey = providerName.obs;
    profile =
        (ProviderProfileCatalog.byName[providerName] ??
                ProviderProfileCatalog.byName.values.first)
            .obs;
  }
}
