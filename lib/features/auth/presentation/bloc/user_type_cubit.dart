import 'package:jecpoapp/core/utils/enum_holder.dart';
import 'package:jecpoapp/exports.dart';

// enum UserType { seller, buyer, none }

class UserTypeCubit extends Cubit<UserType> {
  final SecureLocalStorage _secureLocalStorage;
  UserTypeCubit(this._secureLocalStorage) : super(UserType.none){
    _loadUserType();
  }

  UserType get selectedUserType => state;

  Future<UserType> getUserType() async {
    final userType = await _secureLocalStorage.load(key: "user_type", boxName: "cache");
    if (userType.isNotEmpty) {
      if (userType == UserType.seller.name) {
        return UserType.seller;
      } else if (userType == UserType.buyer.name) {
        return UserType.buyer;
      }
    }
    return UserType.none;
  }

  Future<void> setUserType(UserType type) async {
    final userType = await _secureLocalStorage.save(key: "user_type", value: type.name, boxName: "cache");
    emit(type);
  }
  Future<void> removeUserType() async {
    final userType = await _secureLocalStorage.delete(key: "user_type", boxName: "cache");
    emit(UserType.none);
  }

  Future<void> _loadUserType() async {
    final userType = await _secureLocalStorage.load(key: "user_type", boxName: "cache");
    if (userType.isNotEmpty) {
      if (userType == UserType.seller.name) {
        emit(UserType.seller);
      } else if (userType == UserType.buyer.name) {
        emit(UserType.buyer);
      }
    }else{
      emit(UserType.none);
    }

  }
}