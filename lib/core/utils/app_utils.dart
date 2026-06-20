import 'dart:io';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jecpoapp/core/constants/AppConstants.dart';
import 'package:jecpoapp/core/utils/app_context/app_context.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/user_type_cubit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';

import 'enum_holder.dart';

class Util {

  static String countryCodeToFlagEmoji(String? countryCode) {
    if (countryCode == '' || countryCode == null) {
      return "";
    }
    String flag = countryCode.toUpperCase().replaceAllMapped(RegExp(r'[A-Z]'),
            (match) => String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397));
    return flag;
  }

  static Future<String?> openCameraOrGallery(
      {required String pickerType}) async {
    XFile? image;

    switch (pickerType) {
      case "gallery":

      /// GALLERY IMAGE PICKER
        image = await ImagePicker()
            .pickImage(source: ImageSource.gallery, imageQuality: 50);
        break;

    /// CAMERA CAPTURE CODE
      case "camera":
        image = await ImagePicker().pickImage(
            source: ImageSource.camera,
            imageQuality: 50,
            preferredCameraDevice: CameraDevice.front);
        break;
    }

    if (image != null) {
      return image.path;
    } else {
      debugPrint('Image not Selected');
      return null;
    }
  }

  static Future<String?> getDeviceID() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.device; // unique ID on Android
    }
    return null;
  }

  static String getDeviceType()  {
    if (Platform.isIOS) {
      return 'iOS';
    } else if (Platform.isAndroid) {
      return 'Android';
    }
    return '';
  }

  static void showCustomDialog(
      Color barrierColor,
      BuildContext context,
      Widget childWidget,
      ) {
    showDialog(
        context: context,
        barrierColor: barrierColor,
        builder: (BuildContext context) {
          return childWidget;
        });
  }

  static String getFcmToken() {
    return AppConstants.FCM_TOKEN;
  }

  static String getUserType() {
    String userType = '';
    userType = GlobalContext.currentContext!
        .read<UserTypeCubit>()
        .selectedUserType
        .name;
    if (userType == UserType.buyer.name) {
      userType = '/user';
    } else {
      userType = '/seller';
    }
    return userType;
  }
  static Future<String> createStripe({required String name, required CardDetails card}) async {
    await Stripe.instance.dangerouslyUpdateCardDetails(card);

    PaymentMethod paymentMethod = await Stripe.instance.createPaymentMethod(
      params: PaymentMethodParams.card(
        paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
                name: name
            )
        ),
      ),
    );
    return paymentMethod.id;
  }

  static bool checkVideoExtension(String imageUrls) {
    return (imageUrls.endsWith('MOV') ||
        imageUrls.endsWith('mov') ||
        imageUrls.endsWith('MP4') ||
        imageUrls.endsWith('mp4') ||
        imageUrls.endsWith('AVI') ||
        imageUrls.endsWith('avi'));
  }

  static Future<Uint8List> getThumbnail(String path) async {
    final uint8list = await VideoCompress.getByteThumbnail(
      path,
      quality: 30,
    );
    return uint8list!;
  }

  static Future<String?> getVideoThumbnail(String videoPath) async {
    final uint8list = await getThumbnail(videoPath);

    final thumbnailPath = await convertThumbnailToFilePath(uint8list);
    return thumbnailPath;
  }

  static Future<String> convertThumbnailToFilePath(
      Uint8List thumbnailData) async {
    final tempDir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final tempFile = File('${tempDir.path}/image_$timestamp.jpg');

    await tempFile.writeAsBytes(thumbnailData);

    final thumbnailPath = tempFile.path;
    return thumbnailPath;
  }

  static Future<PlatformFile?> pickMedia() async{
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.media,
      compressionQuality: 30
    );
    if(result != null){
      return result.files.first;
    }else{
      print('No files selected');
    }
    return null;
  }

  static String sanitizeInput({
    required String input,
    required bool isPhoneNumber,
    required bool isLinks,
    required bool isExchangeEmail,
  }) {
    String sanitizedInput = input;

    if (isPhoneNumber) {
      sanitizedInput = sanitizedInput.replaceAll(RegExp(r'\b\d{10,}\b'), '');
    }
    if (isLinks) {
      sanitizedInput = sanitizedInput.replaceAll(
        RegExp(r'(https?:\/\/[^\s]+|www\.[^\s]+)', caseSensitive: false),
        '',
      );
    }
    if (isExchangeEmail) {
      sanitizedInput = sanitizedInput.replaceAll(
        RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'),
        '',
      );
    }

    return sanitizedInput;
  }

}