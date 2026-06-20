class AddressModel {
  int? id;
  int? userId;
  String? fullname;
  String? label;
  bool? isDefault;
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? company;
  String? address;
  String? apartment;
  String? city;
  String? country;
  String? region;
  String? postcode;
  String? createdAt;
  String? updatedAt;
  int? shippingAddressId;

  AddressModel(
      {this.id,
        this.userId,
        this.fullname,
        this.label,
        this.isDefault,
        this.firstName,
        this.lastName,
        this.email,
        this.phone,
        this.company,
        this.address,
        this.apartment,
        this.city,
        this.country,
        this.region,
        this.postcode,
        this.createdAt,
        this.updatedAt,
        this.shippingAddressId
      });

  AddressModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    fullname = json['fullname'];
    label = json['label'];
    isDefault = json['is_default'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    phone = json['phone'];
    company = json['company'];
    address = json['address'];
    apartment = json['apartment'];
    city = json['city'];
    country = json['country'];
    region = json['region'];
    postcode = json['postcode'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    shippingAddressId = json['shipping_address_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['fullname'] = fullname;
    data['label'] = label;
    data['is_default'] = isDefault;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['phone'] = phone;
    data['company'] = company;
    data['address'] = address;
    data['apartment'] = apartment;
    data['city'] = city;
    data['country'] = country;
    data['region'] = region;
    data['postcode'] = postcode;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['shipping_address_id'] = shippingAddressId;
    return data;
  }
}
