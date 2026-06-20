import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';

class OrderDetailModel extends MyCartModel {

  OrderDetailModel({
    super.cartId,
    super.cartTotal,
    super.cart,
    super.cartTotalAfterPromo
  });

  OrderDetailModel.fromJson(super.json) : super.fromJson();

  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    return data;
  }

  @override
  OrderDetailModel copyWith({
    int? cartId,
    int? cartTotal,
    List<Cart>? cart,
    int? cartTotalAfterPromo,
  }) {
    return OrderDetailModel(
      cartId: cartId ?? this.cartId,
      cartTotal: cartTotal ?? this.cartTotal,
      cart: cart ?? this.cart,
      cartTotalAfterPromo: cartTotalAfterPromo ?? this.cartTotalAfterPromo
    );
  }
}
