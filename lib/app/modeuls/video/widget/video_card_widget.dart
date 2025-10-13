import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VideoCard extends StatelessWidget {
  final String videoUrl;
  final String thumbnailUrl;
  final String title;
  final String? description;
  final String publishedAt;
  final Function() onTap;

  VideoCard({
    super.key,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.title,
    this.description,
    required this.publishedAt,
    required this.onTap,
  });

  final _controller = YoutubePlayerController(
    params: YoutubePlayerParams(
      mute: false,
      showControls: true,
      showFullscreenButton: true,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SingleChildScrollView(
        child: Container(
          width: 200,
          // margin: const EdgeInsets.symmetric(vertical: 12),
          padding: EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            // borderRadius: BorderRadius.circular(8),
            // color: Colors.white,
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.grey.withOpacity(0.2),
            //     spreadRadius: 1,
            //     blurRadius: 5,
            //     offset: const Offset(0, 2),
            //   ),
            // ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ClipRRect(
              //     borderRadius:
              //         const BorderRadius.vertical(top: Radius.circular(8)),
              //     child: AspectRatio(
              //       aspectRatio: 16 / 9,
              //       child: Image.network(thumbnailUrl, fit: BoxFit.cover,),
              //     ),
              // YoutubePlayer(
              //   controller: _controller,
              //   aspectRatio: 16 / 9,
              // )
              //  YoutubePlayerIFrame(
              //                 controller: YoutubePlayerController(
              //                   initialVideoId: videoId,
              //                   params: const YoutubePlayerParams(
              //                     showFullscreenButton: false,
              //                     autoPlay: false,
              //                     showControls: false,
              //                     mute: false,
              //                   ),
              //                 ),
              //                 aspectRatio: 16 / 9,
              //               ),
              //           ),
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(0),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Background: either image or black screen
                      Positioned.fill(
                        child: thumbnailUrl.isNotEmpty
                            ? Image.network(
                                thumbnailUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(color: Colors.black);
                                },
                              )
                            : Container(color: Colors.black),
                      ),

                      // Play button (centered)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Container(
                          color: Colors.black.withOpacity(0.4),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 48,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        // color: Colors.black,
                      ),
                      maxLines: 2,
                    ),
                    if (description != null)
                      Text(
                        description!,
                        style: TextStyle(
                          // color: Colors.grey[600],
                          fontSize: 12,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    Text(
                      publishedAt,
                      style: TextStyle(
                        // color: Colors.grey[600],
                        fontSize: 12,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
