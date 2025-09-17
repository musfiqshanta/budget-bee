import 'package:get/get.dart';

class NavigationController extends GetxController {
  static NavigationController get to => Get.find();
  
  final RxInt currentIndex = 0.obs;
  
  void changePage(int index) {
    currentIndex.value = index;
    // No need to navigate since we're using the same screen with different content
  }
  
  void goToHome() => changePage(0);
  void goToGrid() => changePage(1);
  void goToChart() => changePage(2);
  void goToProfile() => changePage(3);
}
