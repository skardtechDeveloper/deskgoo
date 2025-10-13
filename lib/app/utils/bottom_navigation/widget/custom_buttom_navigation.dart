import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_route_names.dart';
import '../../../themes/custom_colors.dart';
import '../controller/bottom_navigation_controller.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<BottomNavigationProvider>(context);
    final currentIndex = navigationProvider.currentIndex;

    return BottomNavigationBar(
      // unselectedItemColor: Colors.black,
      selectedItemColor: CustomColors.primaryColor,
      currentIndex: currentIndex,
      onTap: (int newIndex) {
        navigationProvider.updateIndex(newIndex);
        if (newIndex == 0) {
          GoRouter.of(context).pushNamed(AppRouteName.adminDashboardRouteName);
        }
        if (newIndex == 1) {
          // GoRouter.of(context).pushNamed(AppRouteName.categoryRouteName);
        }
        if (newIndex == 2) {
          GoRouter.of(context).pushNamed(AppRouteName.videoCategoryRouteName);
        }
        if (newIndex == 3) {
          // GoRouter.of(context).pushNamed(AppRouteName.userProfileRouteName);
        }
      },
      items: const [
        BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
        BottomNavigationBarItem(
          label: 'Devices',
          icon: Icon(FontAwesomeIcons.mobile),
        ),
        BottomNavigationBarItem(label: 'Video/Help', icon: Icon(Icons.play_circle_outline)),
        BottomNavigationBarItem(label: 'Profile', icon: Icon(Icons.person)),
      ],
    );
  }
}
