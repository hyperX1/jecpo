class NotificationModel {
  int? id;
  String? title;
  int? notifyUserId;
  String? message;
  int? isRead;
  String? createdAt;
  String? createdAtDiff;
  NotifyBy? notifyBy;

  NotificationModel(
      {this.id,
        this.title,
        this.notifyUserId,
        this.message,
        this.isRead,
        this.createdAt,
        this.createdAtDiff,
        this.notifyBy});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    notifyUserId = json['notify_user_id'];
    message = json['message'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
    createdAtDiff = json['created_at_diff'];
    notifyBy = json['notify_by'] != null
        ? new NotifyBy.fromJson(json['notify_by'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['notify_user_id'] = notifyUserId;
    data['message'] = message;
    data['is_read'] = isRead;
    data['created_at'] = createdAt;
    data['created_at_diff'] = createdAtDiff;
    if (notifyBy != null) {
      data['notify_by'] = notifyBy!.toJson();
    }
    return data;
  }
}

class NotifyBy {
  int? id;
  String? firstName;
  String? lastName;
  String? image;

  NotifyBy({this.id, this.firstName, this.lastName, this.image});

  NotifyBy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['image'] = image;
    return data;
  }
}
