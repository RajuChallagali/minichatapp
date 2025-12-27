import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:minichatapp/widgets/user_tile_home.dart';
import '../controllers/home_controller.dart';
import '../widgets/top_tab_switcher.dart';
import '../widgets/user_tile.dart';
import 'chat_view.dart';

class HomeView extends StatelessWidget {
  final c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 40),
          TopTabSwitcher(),

          Expanded(
            child: Obx(() {
              if (c.selectedTab.value == 0) {
                return ListView(
                  children: List.generate(8, (i) {
                    return GestureDetector(
                      onTap: () => Get.to(() => ChatView()),
                      child: const UserTileHome(
                        name: 'Alice Johnson',
          
                        time: '2 min ago',
                      
                      ),
                    );
                  }),
                );
              } else {
                return ListView(
                  children: List.generate(8, (i) {
                    return GestureDetector(
                      onTap: () => Get.to(() => ChatView()),
                      child: UserTile(
                        name: 'Alice Johnson',
                        subtitle: 'See you tomorrow!',
                        time: '2 min ago',
                        unread: i == 0 ? 2 : 0,
                      ),
                    );
                  }),
                );
              }
            }),
          ),
        ],
      ),

      floatingActionButton: Obx(() =>
        c.selectedTab.value == 0
            ? FloatingActionButton(
              backgroundColor: Colors.blue,
              shape: const CircleBorder(),
                onPressed: () {},
                child: const Icon(Icons.add, color: Colors.white,),
              )
            : const SizedBox(),
      ),

      
    );
  }
}
