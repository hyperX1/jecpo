class CourierModel {
  int? id;
  String? name;
  String? image;
  String? address;
  num? lat;
  num? long;
  String? createdAt;
  String? updatedAt;
  bool? isSelected;

  CourierModel(
      {this.id,
        this.name,
        this.image,
        this.address,
        this.lat,
        this.long,
        this.createdAt,
        this.updatedAt,
        this.isSelected = false
      });

  CourierModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    address = json['address'];
    lat = json['lat'];
    long = json['long'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['address'] = address;
    data['lat'] = lat;
    data['long'] = long;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
