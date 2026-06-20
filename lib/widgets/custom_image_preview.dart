import 'package:jecpoapp/exports.dart';

class CustomImagePreview extends StatelessWidget {
  final String src;
  final bool isCircular;
  final BoxFit? fit;
  final Color? color;
  final double? size;

  const CustomImagePreview(
    this.src, {
    super.key,
    this.isCircular = false,
    this.fit,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    if (src.isEmpty) {
      return _buildContainer(
        child: Center(
          child: Icon(Icons.error)
        ),
      );
    } else if (src.startsWith('http')) {
      return _buildContainer(
        child: CachedNetworkImage(
          imageUrl: src,
          fit: fit ?? BoxFit.cover,
          color: color,
          // maxHeightDiskCache: 200,
          // maxWidthDiskCache: 200,
          placeholder: (context, _) => const Skeleton(),
          errorWidget: (_, __, ___) => const Icon(Icons.error),
        ),
      );
    } else {
      // Case: Image source is a local file
      return _buildContainer(
        child: Image.file(
          File(src),
          fit: fit ?? BoxFit.cover,
        ),
      );
    }
  }

  /// Builds a container for either circular or square shape
  Widget _buildContainer({required Widget child}) {
    return isCircular
        ? ClipOval(
            child: Container(
              width: size ?? 100.0,
              height: size ?? 100.0,
              color: src.isEmpty ? color : null,
              child: child,
            ),
          )
        : Container(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius:
                  isCircular ? null : BorderRadius.circular(8.0), // Optional
            ),
            child: child,
          );
  }
}
