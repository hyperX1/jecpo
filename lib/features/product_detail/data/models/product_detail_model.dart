class ProductDetailModel {
  int? id;
  int? vendorId;
  String? vendorName;
  String? vendorImage;
  String? userType;
  int? chatId;
  String? title;
  String? description;
  String? longDescription;
  String? additionalInformation;
  String? price;
  String? discountedPrice;
  String? stock;
  Category? category;
  String? averageRating;
  int? quantity;
  bool? inCart;
  bool? isFavorite;
  List<String>? images;
  List<Variations>? variations;
  List<Reviews>? reviews;

  ProductDetailModel(
      {this.id,
        this.title,
        this.vendorId,
        this.vendorName,
        this.vendorImage,
        this.userType,
        this.chatId,
        this.description,
        this.longDescription,
        this.additionalInformation,
        this.price,
        this.quantity,
        this.discountedPrice,
        this.stock,
        this.category,
        this.averageRating,
        this.inCart,
        this.isFavorite,
        this.images,
        this.variations,
        this.reviews});

  ProductDetailModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    vendorId = json["vendor_id"];
    vendorName = json["vendor_name"];
    vendorImage = json["vendor_image"];
    userType = json["user_type"];
    chatId = json['chat_id'];
    description = json['description'];
    longDescription = json['long_description'];
    additionalInformation = json['additional_information'];
    price = json['price'];
    discountedPrice = json['discounted_price'];
    stock = json['stock'];
    category = json['category'] != null
        ? Category.fromJson(json['category'])
        : null;
    averageRating = json['average_rating'];
    inCart = json['in_cart'];
    isFavorite = json['is_favorite'];
    quantity = json['quantity'];
    if (json['images'] != null) {
      images = <String>[];
      images = json['images'].cast<String>();
    }
    if (json['variations'] != null) {
      variations = <Variations>[];
      json['variations'].forEach((v) {
        variations!.add(Variations.fromJson(v));
      });
    }
    if (json['reviews'] != null) {
      reviews = <Reviews>[];
      json['reviews'].forEach((v) {
        reviews!.add(Reviews.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['long_description'] = longDescription;
    data['additional_information'] = additionalInformation;
    data['price'] = price;
    data['discounted_price'] = discountedPrice;
    data['stock'] = stock;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    data['average_rating'] = averageRating;
    data['in_cart'] = inCart;
    data['is_favorite'] = isFavorite;
    data['quantity'] = quantity;
    // if (this.images != null) {
    //   data['images'] = this.images!.map((v) => v.toJson()).toList();
    // }
    if (variations != null) {
      data['variations'] = variations!.map((v) => v.toJson()).toList();
    }
    if (reviews != null) {
      data['reviews'] = reviews!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  ProductDetailModel copyWith({
    int? id,
    String? title,
    String? description,
    String? longDescription,
    String? additionalInformation,
    String? price,
    String? discountedPrice,
    String? stock,
    Category? category,
    String? averageRating,
    int? quantity,
    bool? inCart,
    bool? isFavorite,
    List<String>? images,
    List<Variations>? variations,
    List<Reviews>? reviews,
  }) {
    return ProductDetailModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      longDescription: longDescription ?? this.longDescription,
      additionalInformation: additionalInformation ?? this.additionalInformation,
      price: price ?? this.price,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      stock: stock ?? this.stock,
      category: category ?? this.category,
      averageRating: averageRating ?? this.averageRating,
      quantity: quantity ?? this.quantity,
      inCart: inCart ?? this.inCart,
      isFavorite: isFavorite ?? this.isFavorite,
      images: images ?? this.images,
      variations: variations ?? this.variations,
      reviews: reviews ?? this.reviews,
    );
  }
}

class Category {
  int? id;
  String? title;
  String? slug;
  bool? status;
  int? parentId;
  String? image;
  String? icon;
  String? createdAt;
  String? updatedAt;
  Pivot? pivot;

  Category(
      {this.id,
        this.title,
        this.slug,
        this.status,
        this.parentId,
        this.image,
        this.icon,
        this.createdAt,
        this.updatedAt,
        this.pivot});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    status = json['status'];
    parentId = json['parent_id'];
    image = json['image'];
    icon = json['icon'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    pivot = json['pivot'] != null ? Pivot.fromJson(json['pivot']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['slug'] = slug;
    data['status'] = status;
    data['parent_id'] = parentId;
    data['image'] = image;
    data['icon'] = icon;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (pivot != null) {
      data['pivot'] = pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  int? productId;
  int? categoryId;

  Pivot({this.productId, this.categoryId});

  Pivot.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    categoryId = json['category_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_id'] = productId;
    data['category_id'] = categoryId;
    return data;
  }
}

class Variations {
  int? id;
  String? title;
  List<VariationValues>? variationValues;

  Variations({this.id, this.title, this.variationValues});

  Variations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    if (json['variation_values'] != null) {
      variationValues = <VariationValues>[];
      json['variation_values'].forEach((v) {
        variationValues!.add(VariationValues.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    if (variationValues != null) {
      data['variation_values'] =
          variationValues!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VariationValues {
  int? id;
  int? variationValueId;
  String? title;
  String? additionalPrice;

  VariationValues(
      {this.id, this.variationValueId, this.title, this.additionalPrice});

  VariationValues.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    variationValueId = json['variation_value_id'];
    title = json['title'];
    additionalPrice = json['additional_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['variation_value_id'] = variationValueId;
    data['title'] = title;
    data['additional_price'] = additionalPrice;
    return data;
  }
}

class Reviews {
  int? id;
  int? productId;
  int? userId;
  String? rating;
  String? review;
  String? createdAt;
  String? updatedAt;

  Reviews(
      {this.id,
        this.productId,
        this.userId,
        this.rating,
        this.review,
        this.createdAt,
        this.updatedAt});

  Reviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    userId = json['user_id'];
    rating = json['rating'];
    review = json['review'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_id'] = productId;
    data['user_id'] = userId;
    data['rating'] = rating;
    data['review'] = review;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
