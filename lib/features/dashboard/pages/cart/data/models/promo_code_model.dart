class PromoCode {
  String? type;
  int? promoValue;
  int? total;
  int? promoDiscount;

  PromoCode({this.type, this.promoValue, this.total, this.promoDiscount});

  PromoCode.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    promoValue = json['promo_value'];
    total = json['total'];
    promoDiscount = json['promo_discount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['promo_value'] = promoValue;
    data['total'] = total;
    data['promo_discount'] = promoDiscount;
    return data;
  }
}
