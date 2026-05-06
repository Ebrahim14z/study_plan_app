import 'package:get/get.dart';

class NavigationController extends GetxController {
  var currentIndex = 0.obs;
  void changePage(int i) => currentIndex.value = i;
}
