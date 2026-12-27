
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class DetailVideo extends StatefulWidget {
  final String? videoUrl;

  const DetailVideo({super.key, required this.videoUrl});

  @override
  State<DetailVideo> createState() => _MealVideoState();
}

class _MealVideoState extends State<DetailVideo> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();

    final videoId = YoutubePlayerController.convertUrlToId(
      widget.videoUrl ?? '',
    );

    if (videoId != null) {
      controller = YoutubePlayerController.fromVideoId(
        videoId: videoId,
        autoPlay: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final videoId = YoutubePlayerController.convertUrlToId(
      widget.videoUrl ?? '',
    );

    if (videoId == null) {
      return const Text('No video available');
    }

    return YoutubePlayer(controller: controller);
  }

  @override
  void dispose() {
    if (YoutubePlayerController.convertUrlToId(widget.videoUrl ?? '') != null) {
      controller.close();
    }
    super.dispose();
  }
}