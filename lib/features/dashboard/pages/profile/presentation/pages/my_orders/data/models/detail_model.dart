class DetailModel {
  int? id;
  String? totalAmount;
  int? shippingAddressId;
  String? expectedDeliveryStartDate;
  String? expectedDeliveryEndDate;
  String? createdAt;
  List<OrderHistory>? orderHistory;

  DetailModel(
      {this.id,
        this.totalAmount,
        this.shippingAddressId,
        this.expectedDeliveryStartDate,
        this.expectedDeliveryEndDate,
        this.createdAt,
        this.orderHistory});

  DetailModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    totalAmount = json['total_amount'];
    shippingAddressId = json['shipping_address_id'];
    expectedDeliveryStartDate = json['expected_delivery_start_date'];
    expectedDeliveryEndDate = json['expected_delivery_end_date'];
    createdAt = json['created_at'];
    if (json['order_history'] != null) {
      orderHistory = <OrderHistory>[];
      json['order_history'].forEach((v) {
        orderHistory!.add(OrderHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['total_amount'] = totalAmount;
    data['shipping_address_id'] = shippingAddressId;
    data['expected_delivery_start_date'] = expectedDeliveryStartDate;
    data['expected_delivery_end_date'] = expectedDeliveryEndDate;
    data['created_at'] = createdAt;
    if (orderHistory != null) {
      data['order_history'] =
          orderHistory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderHistory {
  int? id;
  int? orderId;
  String? orderStatusId;
  String? address;
  String? fromAddress;
  String? date;
  String? createdAt;
  String? updatedAt;
  String? deliveryAddress;
  String? phone;
  String? name;
  String? expectedDelivery;

  OrderHistory(
      {this.id,
        this.orderId,
        this.orderStatusId,
        this.address,
        this.fromAddress,
        this.date,
        this.createdAt,
        this.updatedAt,
        this.deliveryAddress,
        this.phone,
        this.name,
        this.expectedDelivery});

  OrderHistory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    orderStatusId = json['order_status_id'];
    address = json['address'];
    fromAddress = json['from_address'];
    date = json['date'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deliveryAddress = json['delivery_address'];
    phone = json['phone'];
    name = json['name'];
    expectedDelivery = json['expected_delivery'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['order_id'] = orderId;
    data['order_status_id'] = orderStatusId;
    data['address'] = address;
    data['from_address'] = fromAddress;
    data['date'] = date;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['delivery_address'] = deliveryAddress;
    data['phone'] = phone;
    data['name'] = name;
    data['expected_delivery'] = expectedDelivery;
    return data;
  }
}
