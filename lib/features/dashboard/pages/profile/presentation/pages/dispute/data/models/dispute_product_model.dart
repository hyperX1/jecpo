import 'dart:io';

class DisputeProductModel {
  String? orderId;
  String? reason;
  String? description;
  List<File>? images;

  DisputeProductModel(
      {this.orderId, this.reason, this.description, this.images});
}
