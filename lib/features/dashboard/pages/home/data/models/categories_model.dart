class Categories {
  int? id;
  String? title;
  String? slug;
  String? image;
  String? icon;
  List<CategoryItems>? categoryItems;

  Categories({this.id, this.title, this.slug, this.image, this.icon, this.categoryItems});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    image = json['image'];
    icon = json['icon'];
    if (json['category_items'] != null) {
      categoryItems = <CategoryItems>[];
      json['category_items'].forEach((v) {
        categoryItems!.add(CategoryItems.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['slug'] = slug;
    data['image'] = image;
    data['icon'] = icon;
    if (categoryItems != null) {
      data['category_items'] = categoryItems!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CategoryItems {
  int? id;
  String? title;
  String? slug;
  String? image;
  String? icon;
  int? parentId;

  CategoryItems(
      {this.id, this.title, this.slug, this.image, this.icon, this.parentId});

  CategoryItems.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    image = json['image'];
    icon = json['icon'];
    parentId = json['parent_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['slug'] = slug;
    data['image'] = image;
    data['icon'] = icon;
    data['parent_id'] = parentId;
    return data;
  }
}

