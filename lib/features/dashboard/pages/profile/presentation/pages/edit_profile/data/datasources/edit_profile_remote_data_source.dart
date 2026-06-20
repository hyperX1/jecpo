import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

sealed class EditProfileRemoteDataSource {
  Future<AppResultState> updateProfile(
      {required String firstName,
      required String lastName,
      required File image});
}

class EditProfileRemoteDataSourceImpl implements EditProfileRemoteDataSource {
  @override
  Future<AppResultState> updateProfile(
      {required String firstName,
      required String lastName,
      File? image}) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          isMultipart: true,
          url: ApiUrl.profileUpdate,
          headerWithAuth: true,
          data: FormData.fromMap({
            'first_name': firstName,
            'last_name': lastName,
            if (image != null && !image.path.startsWith('http'))
              'image': await MultipartFile.fromFile(
                image.path,
                filename: image.path.split('/').last,
              ),
          }));
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        UserModel model = UserModel.fromJson(result.data);
        await LocalStorageHelper().saveUser(model);
        return AppResultState.success(model);
      } else {
        return AppResultState.error(
            Failure(message: result.message, errorCode: result.status ?? 0));
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(
        message: e.toString(),
      ));
    }
  }

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}
