class PaymentCardModel {
  String? id;
  int? customerId;
  String? cardHolderName;
  String? cardNumber;
  int? expiryMonth;
  int? expiryYear;
  String? cardType;
  String? cardImage;
  int? isDefault;
  int? isEnabled;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  PaymentCardModel(
      {this.id,
        this.customerId,
        this.cardHolderName,
        this.cardNumber,
        this.expiryMonth,
        this.expiryYear,
        this.cardType,
        this.cardImage,
        this.isDefault,
        this.isEnabled,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  PaymentCardModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    customerId = json['customer_id'];
    cardHolderName = json['card_holder_name'];
    cardNumber = json['card_number'];
    expiryMonth = json['expiry_month'];
    expiryYear = json['expiry_year'];
    cardType = json['card_type'];
    cardImage = json['card_image'];
    isDefault = json['is_default'];
    isEnabled = json['is_enabled'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['customer_id'] = customerId;
    data['card_holder_name'] = cardHolderName;
    data['card_number'] = cardNumber;
    data['expiry_month'] = expiryMonth;
    data['expiry_year'] = expiryYear;
    data['card_type'] = cardType;
    data['card_image'] = cardImage;
    data['is_default'] = isDefault;
    data['is_enabled'] = isEnabled;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is PaymentCardModel &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              customerId == other.customerId &&
              cardHolderName == other.cardHolderName &&
              cardNumber == other.cardNumber &&
              expiryMonth == other.expiryMonth &&
              expiryYear == other.expiryYear &&
              cardType == other.cardType &&
              cardImage == other.cardImage &&
              isDefault == other.isDefault &&
              isEnabled == other.isEnabled;

  @override
  int get hashCode =>
      id.hashCode ^
      customerId.hashCode ^
      cardHolderName.hashCode ^
      cardNumber.hashCode ^
      expiryMonth.hashCode ^
      expiryYear.hashCode ^
      cardType.hashCode ^
      cardImage.hashCode ^
      isDefault.hashCode ^
      isEnabled.hashCode;

}
