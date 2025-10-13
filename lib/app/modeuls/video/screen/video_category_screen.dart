import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ticketing_system/app/modeuls/video/controller/video_controller.dart';
import 'package:ticketing_system/app/routes/app_route_names.dart';
import 'package:ticketing_system/app/themes/custom_colors.dart';
import 'package:ticketing_system/app/utils/bottom_navigation/widget/custom_buttom_navigation.dart';
import 'package:ticketing_system/app/utils/list_tile/list_tile_icons.dart';
import 'package:ticketing_system/app/widgets/appbar/custom_appbar.dart';
import 'package:ticketing_system/app/widgets/appbar/standard_appbar.dart';

class VideoCategoryScreen extends StatelessWidget {
  const VideoCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: standardAppBar(context: context, title: 'Video/Help'),
      bottomNavigationBar: CustomBottomNavBar(),
      body: _buildUI(context),
    );
  }

  Widget _buildUI(context){
    return SafeArea(
      child: Consumer<VideoController>(
        builder: (context, video, _) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  'Video Library',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ListTileIconsCard(
                  icon: Icons.phonelink_setup,
                  iconColor: CustomColors.primaryColor,
                  title: 'Setup',
                  onTap: () {
                    video.setSelectedVideoCategory(category: 'Setup');
                    GoRouter.of(
                      context,
                    ).pushNamed(AppRouteName.videoListRouteName);
                  },
                ),
                ListTileIconsCard(
                  icon: Icons.payment,
                  iconColor: CustomColors.primaryColor,
                  title: 'Billing',
                  onTap: () {
                    video.setSelectedVideoCategory(category: 'Billing');
                    GoRouter.of(
                      context,
                    ).pushNamed(AppRouteName.videoListRouteName);
                  },
                ),
                ListTileIconsCard(
                  icon: Icons.troubleshoot,
                  iconColor: CustomColors.primaryColor,
                  title: 'Troubleshooting',
                  onTap: () {
                    video.setSelectedVideoCategory(category: 'Troubleshooting');
                    GoRouter.of(
                      context,
                    ).pushNamed(AppRouteName.videoListRouteName);
                  },
                ),
                ListTileIconsCard(
                  icon: Icons.tips_and_updates_outlined,
                  iconColor: CustomColors.primaryColor,
                  title: 'Tips',
                  onTap: () {
                    video.setSelectedVideoCategory(category: 'Tips');
                    GoRouter.of(
                      context,
                    ).pushNamed(AppRouteName.videoListRouteName);
                  },
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}
