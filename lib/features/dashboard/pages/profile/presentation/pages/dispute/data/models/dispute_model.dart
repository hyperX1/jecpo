import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';

class DisputeModel {
  int? disputeId;
  bool? isActive;
  int? orderId;
  String? totalAmount;
  String? orderStatus;
  List<Cart>? orderedProducts;

  DisputeModel(
      {this.disputeId,
        this.isActive,
        this.orderId,
        this.totalAmount,
        this.orderStatus,
        this.orderedProducts});

  DisputeModel.fromJson(Map<String, dynamic> json) {
    disputeId = json['dispute_id'];
    isActive = json['is_active'];
    orderId = json['order_id'];
    totalAmount = json['total_amount'];
    orderStatus = json['order_status'];
    if (json['ordered_products'] != null) {
      orderedProducts = <Cart>[];
      json['ordered_products'].forEach((v) {
        orderedProducts!.add(Cart.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['dispute_id'] = disputeId;
    data['is_active'] = isActive;
    data['order_id'] = orderId;
    data['total_amount'] = totalAmount;
    data['order_status'] = orderStatus;
    if (orderedProducts != null) {
      data['ordered_products'] =
          orderedProducts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
