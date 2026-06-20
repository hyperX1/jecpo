import 'dart:ui';

import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/media_file_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';
import 'package:jecpoapp/widgets/multiple_media_grid/image_viewer.dart';

class MultipleMediaGrid extends StatefulWidget {
  final List<String> imageUrls;
  final double marginLeft;
  final double marginTop;
  final double marginRight;
  final double marginBottom;

  const MultipleMediaGrid({
    super.key,
    this.marginLeft = 5,
    this.marginTop = 5,
    this.marginRight = 5,
    this.marginBottom = 5,
    required this.imageUrls,
  });

  @override
  State<MultipleMediaGrid> createState() => _MultipleMediaGridState();
}

class _MultipleMediaGridState extends State<MultipleMediaGrid> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.maxWidth,
        height: constraints.maxWidth,
        margin: EdgeInsets.fromLTRB(
          widget.marginLeft,
          widget.marginTop,
          widget.marginRight,
          widget.marginBottom,
        ),
        child: MultipleImageView(
          imageUrls: widget.imageUrls,
        ),
      ),
    );
  }
}

class MultipleImageView extends StatefulWidget {
  final List<String> imageUrls;

  const MultipleImageView({
    super.key,
    required this.imageUrls,
  });

  @override
  State<MultipleImageView> createState() => _MultipleImageViewState();
}

class _MultipleImageViewState extends State<MultipleImageView> {
  List<MediaFile> _urls = [];

  @override
  void initState() {
    checkUrlsFirst();
    super.initState();
  }

  checkUrlsFirst() async {
    for (var i in widget.imageUrls) {
      if (Util.checkVideoExtension(i)) {
        final thumbnailPath = await Util.getVideoThumbnail(i);
        _urls = [
          ..._urls,
          MediaFile(
            file: File(thumbnailPath!),
            originalFile: File(i),
            isVideo: true,
          ),
        ];
      } else {
        _urls = [
          ..._urls,
          MediaFile(
            file: File(i),
            originalFile: File(i),
            isVideo: false,
          ),
        ];
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: _contentRender(),
    );
  }

  List<Widget> _contentRender() {
    switch (_urls.length) {
      case 1:
        return _singleImageView();

      case 2:
        return _twoImageView();

      case 3:
        return _threeImageView();

      case 4:
        return _foureImageView();

      default:
        return _multipleImageView();
    }
  }

  List<Widget> _singleImageView() {
    return [
      Expanded(
        child: buildImageStack(0),
      ),
    ];
  }

  List<Widget> _twoImageView() {
    return [
      Expanded(flex: 1, child: buildImageStack(0)),
      const SizedBox(width: 5),
      Expanded(flex: 1, child: buildImageStack(1))
    ];
  }

  List<Widget> _threeImageView() {
    return [
      Expanded(flex: 1, child: buildImageStack(0)),
      const SizedBox(width: 5),
      Expanded(
        flex: 1,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 1, child: buildImageStack(1)),
            const SizedBox(height: 5),
            Expanded(flex: 1, child: buildImageStack(2)),
          ],
        ),
      ),
    ];
  }

  List<Widget> _foureImageView() {
    return [
      Expanded(flex: 2, child: buildImageStack(0)),
      const SizedBox(width: 5),
      Expanded(
        flex: 1,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 1, child: buildImageStack(1)),
            const SizedBox(height: 5),
            Expanded(flex: 1, child: buildImageStack(2)),
            const SizedBox(height: 5),
            Expanded(flex: 1, child: buildImageStack(3)),
          ],
        ),
      ),
    ];
  }

  List<Widget> _multipleImageView() {
    return [
      Expanded(flex: 2, child: buildImageStack(0)),
      const SizedBox(width: 5),
      Expanded(
        flex: 1,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 1, child: buildImageStack(1)),
            const SizedBox(height: 5),
            Expanded(flex: 1, child: buildImageStack(2)),
            const SizedBox(height: 5),
            Expanded(flex: 1, child: buildImageStack(3)),
          ],
        ),
      ),
    ];
  }

  Widget buildImageStack(int index) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ImageViewer(
            imageUrls: _urls,
            index: index,
          ),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: _urls[index].isVideo
                ? Stack(
                    children: [
                      Positioned.fill(
                        child: CustomImagePreview(
                          _urls[index].file.path,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: ClipRect(
                          child: BackdropFilter(
                            filter:
                                ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                            child: Container(
                              width: 20.0,
                              height: 20.0,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300.withOpacity(0.5),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.play_arrow,
                                size: 14.w,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                : CustomImagePreview(
                    _urls[index].file.path,
                    fit: BoxFit.cover,
                  ),
          ),
          widget.imageUrls.length > 4
              ? index == 3
                  ? Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                      ),
                      child: Text(
                        '+${widget.imageUrls.length - 4}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontFamily: "Gilroy",
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : const SizedBox.shrink()
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

