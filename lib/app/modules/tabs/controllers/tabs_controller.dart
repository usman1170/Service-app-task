import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../models/tab_item_data.dart';

class TabsController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  final List<TabItemData> tabs = [
    TabItemData(label: 'Home', iconPath: Assets.svgs.home),
    TabItemData(label: 'Bookings', iconPath: Assets.svgs.bookings),
    TabItemData(label: 'Chats', iconPath: Assets.svgs.chats),
    TabItemData(label: 'Profile', iconPath: Assets.svgs.profile),
  ];

  void changeTab(int index) {
    if (index == selectedIndex.value) {
      return;
    }
    selectedIndex.value = index;
  }
}
