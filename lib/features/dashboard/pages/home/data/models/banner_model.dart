class BannerModel {
  int? id;
  String? shortCode;
  String? name;
  List<String>? images;
  BannerModel({this.id, this.shortCode, this.name, this.images});

  BannerModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shortCode = json['short_code'];
    name = json['name'];
    if (json['data'] != null) {
      images = json['data'].cast<String>();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['short_code'] = shortCode;
    data['name'] = name;
    data['data'] = images;
    return data;
  }
}
