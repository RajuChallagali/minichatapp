import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/bottom_nav_controller.dart';
import 'home_view.dart';
import 'placeholder_view.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.put(BottomNavController());

    return Obx(() => Scaffold(
          body: IndexedStack(
            index: nav.index.value,
            children: [
              HomeView(),
              PlaceholderView(title: 'Offers'),
              PlaceholderView(title: 'Settings'),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: nav.index.value,
            onDestinationSelected: (i) => nav.index.value = i,
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.local_offer), label: 'Offers'),
              NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
            ],
          ),
        ));
  }
}
