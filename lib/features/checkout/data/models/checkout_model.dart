class CheckoutModel {
  int? shippingAddressId;
  int? totalAmount;
  int? courierServiceId;
  int? promoAmount;
  String? paymentType;
  String? cardId;
  String? promoCode;

  CheckoutModel({
    this.shippingAddressId,
    this.totalAmount,
    this.courierServiceId,
    this.promoAmount,
    this.paymentType,
    this.cardId,
    this.promoCode
  });

  factory CheckoutModel.fromJson(Map<String, dynamic> json) {
    return CheckoutModel(
      shippingAddressId: json['shipping_address_id'] as int?,
      totalAmount: json['total_amount'] as int?,
      courierServiceId: json['courier_service_id'] as int?,
      promoAmount: json['promo_amount'] as int?,
      paymentType: json['payment_type'] as String?,
      cardId: json['card_id'] as String?,
      promoCode: json['promo_code'] as String?
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shipping_address_id': shippingAddressId,
      'total_amount': totalAmount,
      'courier_service_id': courierServiceId,
      'promo_amount': promoAmount,
      'payment_type': paymentType,
      'card_id': cardId,
      'promo_code' : promoCode
    };
  }

  CheckoutModel copyWith({
    int? shippingAddressId,
    int? totalAmount,
    int? courierServiceId,
    int? promoAmount,
    String? paymentType,
    String? cardId,
    String? promoCode
  }) {
    return CheckoutModel(
      shippingAddressId: shippingAddressId ?? this.shippingAddressId,
      totalAmount: totalAmount ?? this.totalAmount,
      courierServiceId: courierServiceId ?? this.courierServiceId,
      promoAmount: promoAmount ?? this.promoAmount,
      paymentType: paymentType ?? this.paymentType,
      cardId: cardId ?? this.cardId,
      promoCode: promoCode ?? this.promoCode
    );
  }
}
