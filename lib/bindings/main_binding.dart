import 'package:get/get.dart';
import '../presentation/controllers/dashboard_controller.dart';

/// Main bindings for dependency injection
class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Initialize dashboard controller
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}
