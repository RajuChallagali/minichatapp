import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedTab = 0.obs; // 0 = Users, 1 = Chat History
  var bottomIndex = 0.obs;

  void switchTab(int index) => selectedTab.value = index;
}
