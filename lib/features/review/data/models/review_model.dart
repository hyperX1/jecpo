class ReviewModel {
  num? reviewsAverageRating;
  int? totalReviewCount;
  RatingPercentage? ratingPercentage;

  ReviewModel(
      {this.reviewsAverageRating,
      this.totalReviewCount,
      this.ratingPercentage});

  ReviewModel.fromJson(Map<String, dynamic> json) {
    reviewsAverageRating = json['reviews_average_rating'];
    totalReviewCount = json['total_review_count'];
    ratingPercentage = json['rating_percentage'] != null
        ? RatingPercentage.fromJson(json['rating_percentage'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reviews_average_rating'] = reviewsAverageRating;
    data['total_review_count'] = totalReviewCount;
    if (ratingPercentage != null) {
      data['rating_percentage'] = ratingPercentage!.toJson();
    }
    return data;
  }
}

class RatingPercentage {
  int? excellent;
  int? good;
  int? average;
  int? poor;

  RatingPercentage({this.excellent, this.good, this.average, this.poor});

  RatingPercentage.fromJson(Map<String, dynamic> json) {
    excellent = json['excellent'];
    good = json['good'];
    average = json['average'];
    poor = json['poor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['excellent'] = excellent;
    data['good'] = good;
    data['average'] = average;
    data['poor'] = poor;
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
  List<String>? images;
  User? user;

  Reviews(
      {this.id,
      this.productId,
      this.userId,
      this.rating,
      this.review,
      this.createdAt,
      this.updatedAt,
      this.images,
      this.user});

  Reviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    userId = json['user_id'];
    rating = json['rating'];
    review = json['review'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    images = json['images'].cast<String>();
    user = json['user'] != null ? User.fromJson(json['user']) : null;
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
    data['images'] = images;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? image;

  User({this.id, this.firstName, this.lastName, this.image});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['image'] = image;
    return data;
  }
}
