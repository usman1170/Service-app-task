import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/views/home_view.dart';
import '../widgets/tab_placeholder_page.dart';
import '../widgets/tabs_bottom_bar.dart';
import '../controllers/tabs_controller.dart';

class TabsView extends GetView<TabsController> {
  const TabsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: const [
            HomeView(),
            TabPlaceholderPage(title: 'Bookings'),
            TabPlaceholderPage(title: 'Chats'),
            TabPlaceholderPage(title: 'Profile'),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => TabsBottomBar(
          items: controller.tabs,
          selectedIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
        ),
      ),
    );
  }
}
