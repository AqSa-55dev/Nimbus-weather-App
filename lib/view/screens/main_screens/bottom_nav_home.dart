import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../controller/bottom_nav_controller.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import 'bottom_nav_screens/explore_screen.dart';
import 'bottom_nav_screens/favorites_screen.dart';
import 'bottom_nav_screens/profile_screen.dart';

class BottomNavHome extends StatefulWidget {
  const BottomNavHome({super.key});

  @override
  State<BottomNavHome> createState() => _BottomNavHomeState();
}

class _BottomNavHomeState extends State<BottomNavHome> {
  final bottomNavController = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: bottomNavController.listOfScreens[bottomNavController
            .selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SvgPicture.asset(AppAssets.compassIcon,
                  color: bottomNavController.selectedIndex == 0 ? AppColors
                      .blueColor : AppColors.greyColor),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(AppAssets.heartIcon,
                  color: bottomNavController.selectedIndex == 1 ? AppColors
                      .blueColor : AppColors.greyColor),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(AppAssets.userIcon,
                  color: bottomNavController.selectedIndex == 2 ? AppColors
                      .blueColor : AppColors.greyColor),
              label: 'Profile',
            ),
          ],
          currentIndex: bottomNavController.selectedIndex.value,
          selectedItemColor: AppColors.blueColor,
          unselectedItemColor: Colors.grey,
          onTap: bottomNavController.onItemTapped,
        ),
      );
    });
  }
}
