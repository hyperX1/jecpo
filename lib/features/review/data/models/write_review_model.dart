import 'package:jecpoapp/exports.dart';

class WriteReviewModel{
  String? productId;
  num rating;
  String? review;
  List<File>? images;

  WriteReviewModel({this.productId, this.rating = 1,this.review,this.images});
}