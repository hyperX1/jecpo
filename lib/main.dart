import "package:easy_localization/easy_localization.dart";
import "package:flutter/material.dart";
import "package:flutter_stripe/flutter_stripe.dart";
import "package:hive_flutter/hive_flutter.dart";
import "package:hydrated_bloc/hydrated_bloc.dart";
import "package:jecpoapp/configs/firebase/firebase_message_helper.dart";
import "package:path_provider/path_provider.dart";
import "package:flutter_native_splash/flutter_native_splash.dart";
import "app.dart";
import "configs/adapter/adapter_conf.dart";
import "configs/injector/injector_conf.dart";
import "core/constants/list_translation_locale.dart";
import "core/utils/observer.dart";

//Test
void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await EasyLocalization.ensureInitialized();
  Stripe.publishableKey = "pk_test_51MNDcIKhnNeJ62k96krxqIs2bEWOvaXgkpQwvDxwaIEaiHUpOIkxTbqbp44UIc6Tp8kmEtFS4vX3Y2NWkAL3opfV00E6arGcn1";

  await Future.wait([
    Stripe.instance.applySettings(),
    FirebaseMessageHelper().initializeFirebase(),
    Hive.initFlutter(),
    getTemporaryDirectory().then((path) async {
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: path,
      );
    }),
  ]);

  configureAdapter();

  configureDependencies();

  Bloc.observer = AppBlocObserver();

  runApp(
    EasyLocalization(
      supportedLocales: const [englishLocale],
      path: "assets/translations",
      startLocale: englishLocale,
      child: const MyApp(),
    ),
  );
}
