import 'package:get/get.dart';

class UsersController extends GetxController {
  var users = <String>['John', 'Mary'].obs;

  void addUser(String name) {
    if (name.trim().isNotEmpty) {
      users.add(name.trim());
    }
  }
}
