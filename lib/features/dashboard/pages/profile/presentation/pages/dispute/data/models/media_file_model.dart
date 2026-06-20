import 'package:jecpoapp/exports.dart';

class MediaFile {
  final File file;
  final File originalFile;
  final bool isVideo;

  MediaFile({
    required this.file,
    required this.originalFile,
    required this.isVideo,
  });
}

