import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class SocialVideoPlayer extends StatefulWidget {
  final String url;

  const SocialVideoPlayer({Key? key, required this.url})
      : super(key: key);

  @override
  SocialVideoPlayerState createState() => SocialVideoPlayerState();
}

class SocialVideoPlayerState extends State<SocialVideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  bool changeVolume = false;
  bool isVideoPlaying = false;
  ChewieController? _chewieController;
  late Future<void> _future;


  @override
  void initState() {
    super.initState();
    _videoPlayerController = widget.url.contains('https')
        ? VideoPlayerController.networkUrl(Uri.parse(widget.url))
        : VideoPlayerController.file(File(widget.url));

    _videoPlayerController.addListener(_handleVideoPlayerListener);
    _future = _initializeVideoPlayer();
  }

  @override
  void dispose() {
    _videoPlayerController.removeListener(_handleVideoPlayerListener);
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  Future<void> _initializeVideoPlayer() async {
    await _videoPlayerController.initialize();
    _videoPlayerController.setVolume(0.0);
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      looping: false,
      allowPlaybackSpeedChanging: false,
      showOptions: false,
      allowMuting: false,
      placeholder: Container(color: Colors.black,width: double.maxFinite,),
    );
    _chewieController?.addListener(() {
      if(_chewieController!.isFullScreen){
        setState(() {
          _videoPlayerController.setVolume(1.0);
          changeVolume = true;
        });
      }else{
        setState(() {
          _videoPlayerController.setVolume(0.0);
          changeVolume = false;
        });
      }
    });

  }

  void _handleVideoPlayerListener() {
    final bool isPlaying = _videoPlayerController.value.isPlaying;
    if (isPlaying != isVideoPlaying) {
      setState(() {
        isVideoPlaying = isPlaying;
      });
    }
  }

  setVolume() {
    final double volume = _videoPlayerController.value.volume;
    if (volume == 1.0) {
      setState(() {
        _videoPlayerController.setVolume(0.0);
        changeVolume = false;
      });
    } else {
      setState(() {
        _videoPlayerController.setVolume(1.0);
        changeVolume = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ObjectKey(_videoPlayerController),
      onVisibilityChanged: (visibility) {
        if (visibility.visibleFraction >= 0.7 && !isVideoPlaying) {
          _videoPlayerController.play();
        } else if (visibility.visibleFraction < 0.7 && isVideoPlaying) {
          _videoPlayerController.pause();
        }
      },
      child: Stack(
        children: [
          FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            return _videoPlayerController.value.isInitialized
                ? Chewie(
              controller: _chewieController!,
            )
                : Container(
              width: double.maxFinite,
                  color: Colors.black,
                  child: const Center(child: CircularProgressIndicator(strokeWidth: 2.0,color: AppColors.primaryColor,
            ),),
                );
          }),
          Positioned(
            right: Platform.isIOS ? 10 : 50,
            bottom: 43,
            child: GestureDetector(
              onTap: () {
                setVolume();
              },
              child: Container(
                  decoration: BoxDecoration(
                      color: Platform.isIOS ? AppColors.grayFCFCFC : Colors.transparent,
                    shape: BoxShape.circle
                  ),
                  padding: EdgeInsets.all( 7),
                  child: Icon(
                    changeVolume ? Icons.volume_up : Icons.volume_off,
                    color: Colors.white,
                    size: 15,
                  )),
            ),
          )
        ],
      ),
    );
  }
}
