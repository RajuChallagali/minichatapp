import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatController extends GetxController {
  var messages = [].obs;

  @override
  void onInit() {
    fetchMessages();
    Timer.periodic(const Duration(seconds: 5), (_) => fetchMessages());
    super.onInit();
  }

  Future<void> fetchMessages() async {
    final res = await http.get(
      Uri.parse('https://dummyjson.com/comments?limit=10'),
    );

    if (res.statusCode == 200) {
      messages.value = json.decode(res.body)['comments'];
    }
  }
}
