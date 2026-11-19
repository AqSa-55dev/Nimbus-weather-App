import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../view/screens/main_screens/bottom_nav_screens/explore_screen.dart';
import '../view/screens/main_screens/bottom_nav_screens/favorites_screen.dart';
import '../view/screens/main_screens/bottom_nav_screens/profile_screen.dart';

class BottomNavController extends GetxController {
  RxInt selectedIndex = 0.obs;
  void onItemTapped(int index) {
    selectedIndex.value = index;
  }
  List get listOfScreens => [
    ExploreScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];
}
