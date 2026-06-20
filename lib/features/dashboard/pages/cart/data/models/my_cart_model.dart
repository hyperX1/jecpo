class MyCartModel {
  int? cartId;
  int? cartTotal;
  int? cartTotalAfterPromo;
  List<Cart>? cart;

  MyCartModel({this.cartId, this.cartTotal, this.cart,this.cartTotalAfterPromo});

  MyCartModel.fromJson(Map<String, dynamic> json) {
    cartId = json['cart_id'];
    cartTotal = json['cart_total'];
    cartTotalAfterPromo = json['cart_total_after_promo'];
    if (json['cart'] != null) {
      cart = <Cart>[];
      json['cart'].forEach((v) {
        cart!.add(Cart.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cart_id'] = cartId;
    data['cart_total'] = cartTotal;
    data['cart_total_after_promo'] = cartTotalAfterPromo;
    if (cart != null) {
      data['cart'] = cart!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  MyCartModel copyWith({
    int? cartId,
    int? cartTotal,
    int? cartTotalAfterPromo,
    List<Cart>? cart,
  }) {
    return MyCartModel(
      cartId: cartId ?? this.cartId,
      cartTotal: cartTotal ?? this.cartTotal,
      cartTotalAfterPromo: cartTotalAfterPromo ??  this.cartTotalAfterPromo,
      cart: cart ?? this.cart,
    );
  }
}


class Cart {
  int? id;
  int? productId;
  String? productName;
  String? productDescription;
  int? productQuantity;
  int? quantity;
  int? price;
  int? unitPrice;
  String? image;
  String? expectedDeliveryDate;

  Cart(
      {this.id,
        this.productId,
        this.productName,
        this.productDescription,
        this.quantity,
        this.productQuantity,
        this.price,
        this.unitPrice,
        this.image,
        this.expectedDeliveryDate
      });

  Cart.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    productName = json['product_name'];
    productDescription = json['product_description'];
    quantity = json['quantity'];
    productQuantity = json['product_quantity'];
    price = json['price'];
    unitPrice = json['unit_price'];
    image = json['image'];
    expectedDeliveryDate = json['expected_delivery_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_id'] = productId;
    data['product_name'] = productName;
    data['product_description'] = productDescription;
    data['quantity'] = quantity;
    data['product_quantity'] = productQuantity;
    data['price'] = price;
    data['unit_price'] = unitPrice;
    data['image'] = image;
    data['expected_delivery_date'] = expectedDeliveryDate;
    return data;
  }
}
