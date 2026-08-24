import 'package:get/get.dart';

import '../../home/controllers/home_controller.dart';
import '../controllers/tabs_controller.dart';

class TabsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<TabsController>(() => TabsController());
  }
}
