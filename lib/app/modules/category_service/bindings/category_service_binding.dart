import 'package:get/get.dart';

import '../controllers/category_service_controller.dart';

class CategoryServiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CategoryServiceController>(() => CategoryServiceController());
  }
}
