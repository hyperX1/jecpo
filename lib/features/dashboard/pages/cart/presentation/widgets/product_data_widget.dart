import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/product_list_tile.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/product_model.dart';

class ProductDataWidget extends StatelessWidget {
  final List<ProductItem> products;
  final VoidCallback onTapFavourite;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  const ProductDataWidget(
      {super.key, required this.products, this.physics, this.padding, required this.onTapFavourite});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

// Dynamically calculate the number of columns and aspect ratio based on screen height
    int crossAxisCount;
    double aspectRatio;

    if (screenHeight > 720) {
      crossAxisCount = 2; // More space, use 2 columns for larger height
      aspectRatio = 0.68; // Standard height-to-width ratio
    } else if (screenHeight > 600) {
      crossAxisCount =
          2; // Use 2 columns, slightly smaller aspect ratio for mid-size screens
      aspectRatio = 0.82; // Taller ratio
    } else {
      crossAxisCount = 1; // For small screens with less height, use 1 column
      aspectRatio = 0.85; // Taller aspect ratio to fill the height better
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 8.0.r,
        mainAxisSpacing: 18.0.r,
        childAspectRatio: aspectRatio,
      ),
      itemCount: products.length,
      physics: physics,
      shrinkWrap: true,
      padding: padding,
      itemBuilder: (BuildContext context, int index) {
        return ProductListTile(
          product: products[index],
          onTapFavourite: onTapFavourite,
        );
      },
    );
  }
}
