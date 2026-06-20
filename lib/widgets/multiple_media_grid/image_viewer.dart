import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/media_file_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';
import 'package:jecpoapp/widgets/multiple_media_grid/image_slide_view.dart';
import 'package:jecpoapp/widgets/multiple_media_grid/video_player.dart';

class ImageViewer extends StatelessWidget {
  final List<MediaFile> imageUrls;
  final int index;
  const ImageViewer({
    super.key,
    required this.imageUrls,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: ImageSlideshow(
                initialPage: index,
                indicatorColor: Colors.red,
                indicatorBackgroundColor: Colors.grey,
                isLoop: imageUrls.length > 1,
                onImageRemove: (index) {
                  imageUrls.removeAt(index);
                  if (imageUrls.length < 2) {
                    Navigator.pop(context);
                  }
                },
                children: imageUrls
                    .map(
                      (e) => ClipRect(
                    child: e.isVideo
                        ? SocialVideoPlayer(url: e.originalFile.path)
                        : CustomImagePreview(
                      e.file.path,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
