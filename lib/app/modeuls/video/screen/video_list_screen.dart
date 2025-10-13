import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ticketing_system/app/modeuls/video/controller/video_controller.dart';
import 'package:ticketing_system/app/modeuls/video/widget/video_card_widget.dart';
import 'package:ticketing_system/app/widgets/appbar/custom_appbar.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoListScreen extends StatelessWidget {
  const VideoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<VideoController>(
          builder: (context, video, _) {
            return Column(
              children: [
                CustomAppbar(title: video.selectedVideoCategory),
                // const Divider(),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    primary: false,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                    itemCount: video.videoList.length,
                    itemBuilder: (context, index) {
                      return VideoCard(thumbnailUrl: video.videoList[index].thumbnail, videoUrl: video.videoList[index].url, title: video.videoList[index].title, publishedAt: '20 Sept 2025', onTap: () async {
                        launchUrl(Uri.parse(video.videoList[index].url), mode: LaunchMode.externalApplication);
                      });
                    },
                  ),
                ),
              ],
            );
          }
        ),
      ),
    );
  }
}
