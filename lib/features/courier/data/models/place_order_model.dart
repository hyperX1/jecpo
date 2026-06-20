import 'package:jecpoapp/features/checkout/data/models/checkout_model.dart';

class PlaceOrderModel extends CheckoutModel {

  PlaceOrderModel({
    super.shippingAddressId,
    super.totalAmount,
    super.courierServiceId,
    super.promoAmount,
    super.paymentType,
    super.promoCode,
    super.cardId,
  });

  factory PlaceOrderModel.fromJson(Map<String, dynamic> json) {
    return PlaceOrderModel(
      shippingAddressId: json['shipping_address_id'] as int?,
      totalAmount: json['total_amount'] as int?,
      courierServiceId: json['courier_service_id'] as int?,
      promoAmount: json['promo_amount'] as int?,
      paymentType: json['payment_type'] as String?,
      promoCode: json['promo_code'] as String?,
      cardId: json['card_id'] as String?,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    return json;
  }

  @override
  PlaceOrderModel copyWith({
    int? orderId,
    DateTime? orderDate,
    int? shippingAddressId,
    int? totalAmount,
    int? courierServiceId,
    int? promoAmount,
    String? paymentType,
    String? promoCode,
    String? cardId,
  }) {
    return PlaceOrderModel(
      shippingAddressId: shippingAddressId ?? this.shippingAddressId,
      totalAmount: totalAmount ?? this.totalAmount,
      courierServiceId: courierServiceId ?? this.courierServiceId,
      promoAmount: promoAmount ?? this.promoAmount,
      paymentType: paymentType ?? this.paymentType,
      promoCode: paymentType ?? this.promoCode,
      cardId: cardId ?? this.cardId,
    );
  }
}
