import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  int? id;
  String? firstName;
  String? lastName;
  String? name;
  String? email;
  String? phone;
  dynamic emailVerifiedAt;
  dynamic googleId;
  dynamic facebookId;
  dynamic appleId;
  String? image;
  dynamic metaData;
  String? fcmToken;
  dynamic stripeToken;
  String? deviceId;
  String? deviceType;
  bool? isVerify;
  bool? isApproved;
  bool? isActive;
  int? isSuperAdmin;
  Settings? settings;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isExchangeEmail;
  bool? isLinks;
  bool? isPhoneNumber;
  dynamic deletedAt;
  String? apiToken;

  UserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.name,
    this.email,
    this.phone,
    this.emailVerifiedAt,
    this.googleId,
    this.facebookId,
    this.appleId,
    this.image,
    this.metaData,
    this.fcmToken,
    this.stripeToken,
    this.deviceId,
    this.deviceType,
    this.isVerify,
    this.isApproved,
    this.isActive,
    this.isSuperAdmin,
    this.settings,
    this.createdAt,
    this.updatedAt,
    this.isExchangeEmail,
    this.isLinks,
    this.isPhoneNumber,
    this.deletedAt,
    this.apiToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        emailVerifiedAt: json["email_verified_at"],
        googleId: json["google_id"],
        facebookId: json["facebook_id"],
        appleId: json["apple_id"],
        image: json["image"],
        metaData: json["meta_data"],
        fcmToken: json["fcm_token"],
        stripeToken: json["stripe_token"],
        deviceId: json["device_id"],
        deviceType: json["device_type"],
        isVerify: json["is_verify"],
        isApproved: json["is_approved"],
        isActive: json["is_active"],
        isSuperAdmin: json["is_super_admin"],
        settings: json['settings'] != null
            ? Settings.fromJson(json['settings'])
            : null,
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        isExchangeEmail: json['is_exchange_email'],
        isLinks: json['is_links'],
        isPhoneNumber: json['is_phone_number'],
        deletedAt: json["deleted_at"],
        apiToken: json["apiToken"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "name": name,
        "email": email,
        "phone": phone,
        "email_verified_at": emailVerifiedAt,
        "google_id": googleId,
        "facebook_id": facebookId,
        "apple_id": appleId,
        "image": image,
        "meta_data": metaData,
        "fcm_token": fcmToken,
        "stripe_token": stripeToken,
        "device_id": deviceId,
        "device_type": deviceType,
        "is_verify": isVerify,
        "is_approved": isApproved,
        "is_active": isActive,
        "is_super_admin": isSuperAdmin,
        'settings': settings?.toJson(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "is_exchange_email": isExchangeEmail,
        "is_links": isLinks,
        "is_phone_number": isPhoneNumber,
        "deleted_at": deletedAt,
        "apiToken": apiToken,
      };

  // Method to encode the object as a JSON string
  String encodeJson() {
    return jsonEncode(toJson());
  }

  // Static method to decode a JSON string into a UserModel instance
  static UserModel decodeJson(String jsonString) {
    Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return UserModel.fromJson(jsonMap);
  }
}

class Settings {
  int? pushNotification;

  Settings({this.pushNotification});

  Settings.fromJson(Map<String, dynamic> json) {
    pushNotification = json['push_notification'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['push_notification'] = pushNotification;
    return data;
  }
}
