import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/common/app_loading_widget.dart';

class VideoPlayerContainer extends StatefulWidget {
  final String videoUrl;

  /// Callbacks for HomeController
  final VoidCallback? onPlay;
  final VoidCallback? onPause;
  final VoidCallback? onComplete;

  const VideoPlayerContainer({
    required this.videoUrl,
    this.onPlay,
    this.onPause,
    this.onComplete,
    super.key,
  });

  @override
  State<VideoPlayerContainer> createState() => _VideoPlayerContainerState();
}

class _VideoPlayerContainerState extends State<VideoPlayerContainer> {
  late VideoPlayerController _controller;
  final homeController = Get.find<HomeController>();
  bool _showControls = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) async {
        // Optional: wait 1 second before playing
        await Future.delayed(const Duration(seconds: 1));
        _controller.play();
      })
      ..addListener(_videoListener)
      ..setLooping(false);
  }

  void _videoListener() {
    final value = _controller.value;
    homeController.isVideoPlaying.value = value.isPlaying;

    if (!value.isInitialized) return;

    if (value.isPlaying) {
      widget.onPlay?.call();
    } else {
      widget.onPause?.call();
    }

    if (value.position >= value.duration && !value.isBuffering) {
      widget.onComplete?.call();
    }
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
      homeController.pauseTimer();
    } else {
      _controller.play();
      homeController.startTimer(reset: false);
    }
    setState(() {});
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);

    if (_showControls) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() => _showControls = false);
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_videoListener);
    _controller.pause();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return const AppLoadingWidget.small();
    }

    return GestureDetector(
      onTap: _toggleControls,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
          if (_showControls)
            GestureDetector(
              onTap: _togglePlayPause,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(45),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(18),
                child: Icon(
                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                  size: 42,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
