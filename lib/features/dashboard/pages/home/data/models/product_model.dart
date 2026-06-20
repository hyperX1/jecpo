class ProductModel {
  List<ProductItem>? bestSelling;
  List<ProductItem>? featuredProducts;
  List<ProductItem>? specialProducts;

  ProductModel({this.bestSelling, this.featuredProducts, this.specialProducts});

  ProductModel.fromJson(Map<String, dynamic> json) {
    if (json['best_selling'] != null) {
      bestSelling = <ProductItem>[];
      json['best_selling'].forEach((v) {
        bestSelling!.add(ProductItem.fromJson(v));
      });
    }
    if (json['featured_products'] != null) {
      featuredProducts = <ProductItem>[];
      json['featured_products'].forEach((v) {
        featuredProducts!.add(ProductItem.fromJson(v));
      });
    }
    if (json['special_products'] != null) {
      specialProducts = <ProductItem>[];
      json['special_products'].forEach((v) {
        specialProducts!.add(ProductItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (bestSelling != null) {
      data['best_selling'] = bestSelling!.map((v) => v.toJson()).toList();
    }
    if (featuredProducts != null) {
      data['featured_products'] =
          featuredProducts!.map((v) => v.toJson()).toList();
    }
    if (specialProducts != null) {
      data['special_products'] =
          specialProducts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductItem {
  int? id;
  String? title;
  String? price;
  String? discountedPrice;
  bool? isFeatured;
  bool? isSpecial;
  String? description;
  int? quantity;
  String? stock;
  List<String>? image;
  bool? isFavorite;
  String? averageRating;
  bool? inCart;

  ProductItem({
    this.id,
    this.title,
    this.price,
    this.discountedPrice,
    this.isFeatured,
    this.isSpecial,
    this.description,
    this.quantity,
    this.stock,
    this.image,
    this.isFavorite,
    this.averageRating,
    this.inCart,
  });

  ProductItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = json['price'];
    discountedPrice = json['discounted_price'];
    isFeatured = json['is_featured'];
    isSpecial = json['is_special'];
    description = json['description'];
    quantity = json['quantity'];
    stock = json['stock'];
    image = json['image'].cast<String>();
    isFavorite = json['is_favorite'];
    averageRating = json['average_rating'];
    inCart = json['in_cart'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['price'] = price;
    data['discounted_price'] = discountedPrice;
    data['is_featured'] = isFeatured;
    data['is_special'] = isSpecial;
    data['description'] = description;
    data['quantity'] = quantity;
    data['stock'] = stock;
    data['image'] = image;
    data['is_favorite'] = isFavorite;
    data['average_rating'] = averageRating;
    data['in_cart'] = inCart;
    return data;
  }

  ProductItem copyWith({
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
    return ProductItem(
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
