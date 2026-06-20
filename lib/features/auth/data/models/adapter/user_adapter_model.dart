import 'package:hive_flutter/hive_flutter.dart';

import '../user_model.dart';

class UserAdapter extends TypeAdapter<UserModel> {
  @override
  final typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final data = reader.readList();

    return UserModel(
      id: data[0],
      firstName: data[1],
      lastName: data[2],
      name: data[3],
      email: data[4],
      phone: data[5],
      emailVerifiedAt: data[6],
      googleId: data[7],
      facebookId: data[8],
      appleId: data[9],
      image: data[10], 
      metaData: data[11],
      fcmToken: data[12],
      stripeToken: data[13],
      deviceId: data[14],
      deviceType: data[15],
      isVerify: data[16],
      isActive: data[17],
      isSuperAdmin: data[18],
      settings: data[19],
      createdAt: data[20],
      updatedAt: data[21],
      deletedAt: data[22],
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeList(
        [
          obj.id,
          obj.firstName,
          obj.lastName,
          obj.name,
          obj.email,
          obj.phone,
          obj.emailVerifiedAt,
          obj.googleId,
          obj.facebookId,
          obj.appleId,
          obj.image,
          obj.metaData,
          obj.fcmToken,
          obj.stripeToken,
          obj.deviceId,
          obj.deviceType,
          obj.isVerify,
          obj.isActive,
          obj.isSuperAdmin,
          obj.settings,
          obj.createdAt,
          obj.updatedAt,
          obj.deletedAt,
        ]);
  }
}
