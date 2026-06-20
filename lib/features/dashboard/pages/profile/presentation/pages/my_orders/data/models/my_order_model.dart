import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';

class MyOrderModel {
  int? orderId;
  String? orderAmount;
  String? orderStatus;
  List<Cart>? products;

  MyOrderModel({this.orderId, this.orderAmount, this.products, this.orderStatus});

  MyOrderModel.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderAmount = json['order_amount'];
    orderStatus = json['order_status'];
    if (json['products'] != null) {
      products = <Cart>[];
      json['products'].forEach((v) {
        products!.add(Cart.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['order_amount'] = orderAmount;
    data['order_status'] = orderStatus;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
