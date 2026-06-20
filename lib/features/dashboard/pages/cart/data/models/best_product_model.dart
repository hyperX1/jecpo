import 'package:jecpoapp/features/dashboard/pages/home/data/models/product_model.dart';

class BestProductModel extends ProductItem {
  BestProductModel({
    super.id,
    super.title,
    super.price,
    super.discountedPrice,
    super.isFeatured,
    super.isSpecial,
    super.description,
    super.quantity,
    super.stock,
    super.image,
    super.isFavorite,
    super.averageRating,
    super.inCart,
  });

  BestProductModel.fromJson(super.json) : super.fromJson();

  BestProductModel copyWith({
    int? id,
    String? title,
    String? price,
    String? discountedPrice,
    bool? isFeatured,
    bool? isSpecial,
    String? description,
    int? quantity,
    String? stock,
    List<String>? image,
    bool? isFavorite,
    String? averageRating,
    bool? inCart,
  }) {
    return BestProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      isFeatured: isFeatured ?? this.isFeatured,
      isSpecial: isSpecial ?? this.isSpecial,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      stock: stock ?? this.stock,
      image: image ?? this.image,
      isFavorite: isFavorite ?? this.isFavorite,
      averageRating: averageRating ?? this.averageRating,
      inCart: inCart ?? this.inCart,
    );
  }
}
