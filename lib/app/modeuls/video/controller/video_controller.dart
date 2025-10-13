import 'package:flutter/cupertino.dart';
import 'package:ticketing_system/app/modeuls/video/model/video_model.dart';

class VideoController extends ChangeNotifier {
  final List<VideoModel> _videoList = [
    VideoModel(
      thumbnail: 'https://i.ytimg.com/vi/AxJ-5CRKZ38/hqdefault.jpg',
      url: 'https://youtu.be/AxJ-5CRKZ38?si=VQ98nQcIMiyWNotq',
      title: 'The Dark Knight Rises | Best Of Bane | ClipZone: High Octane Hits',
    ),
    VideoModel(
      thumbnail: 'https://i.ytimg.com/vi/2GfZl4kuVNI/hqdefault.jpg',
      url: 'https://youtu.be/2GfZl4kuVNI?si=ZbKJcJm9dk5V4z5H',
      title: 'Inception (2010) – Dream Within A Dream Scene | Movieclips',
    ),
    VideoModel(
      thumbnail: 'https://i.ytimg.com/vi/EXeTwQWrcwY/hqdefault.jpg',
      url: 'https://youtu.be/EXeTwQWrcwY?si=U3U9ZQoJY8aTtGqE',
      title: 'The Dark Knight (2008) – Trailer | Warner Bros. Entertainment',
    ),
    VideoModel(
      thumbnail: 'https://i.ytimg.com/vi/zSWdZVtXT7E/hqdefault.jpg',
      url: 'https://youtu.be/zSWdZVtXT7E?si=VROEw6ZsWKh1KnNQ',
      title: 'Interstellar – Trailer | Christopher Nolan',
    ),
    VideoModel(
      thumbnail: 'https://i.ytimg.com/vi/YoHD9XEInc0/hqdefault.jpg',
      url: 'https://youtu.be/YoHD9XEInc0?si=1Fv5mYq6rxsGKr1a',
      title: 'Inception – Official Trailer #1 [HD]',
    ),
  ];
  String _selectedVideoCategory = '';


  List<VideoModel> get videoList => _videoList;
  String get selectedVideoCategory => _selectedVideoCategory;

  void setSelectedVideoCategory({required String category}){
    _selectedVideoCategory = category;
    notifyListeners();
  }
}
