import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class TopTabSwitcher extends StatelessWidget {
  final c = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
      margin: const EdgeInsets.all(40),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children:List.generate(2, (i) {
          return Expanded(
            child: GestureDetector(
              onTap: () => c.switchTab(i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: c.selectedTab.value == i
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    i == 0 ? 'Users' : 'Chat History',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: c.selectedTab.value == i
                          ? Colors.black
                          : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    ));
  }
}
