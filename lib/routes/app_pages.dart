import 'package:get/get.dart';

import '../views/chat_view.dart';
import '../views/main_view.dart';

part 'routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: Routes.MAIN, page: () => MainView()),
    GetPage(name: Routes.CHAT, page: () => ChatView()),
  ];
}

