import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/common/widget/connection/connection_listener.dart';
import 'package:jecpoapp/core/common/widget/connection/internet_connectivity_cubit.dart';
import 'package:jecpoapp/core/utils/enum_holder.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_check_sign_in/auth_check_sign_in_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_check_sign_in/auth_check_sign_in_event.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/user_type_cubit.dart';
import 'package:jecpoapp/features/auth/presentation/pages/auth_check_screen.dart';
import 'package:jecpoapp/features/dashboard/domain/bloc/dahboard_bloc.dart';
import 'package:jecpoapp/routes/routes.dart';

import 'configs/injector/injector_conf.dart';
import 'core/blocs/theme/theme_bloc.dart';
import 'core/blocs/translate/translate_bloc.dart';
import 'core/themes/app_theme.dart';
import 'core/utils/app_context/app_context.dart';
import 'features/auth/presentation/bloc/auth/auth_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) => GestureDetector(
        onTap: () => primaryFocus?.unfocus(),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => ConnectionCubit()),
            BlocProvider(create: (context)=>DashboardBloc()),
            BlocProvider(
              create: (_) => getIt<ThemeBloc>(),
            ),
            BlocProvider(
              create: (_) => getIt<TranslateBloc>(),
            ),
            BlocProvider(
              create: (_) => getIt<AuthCheckSignInBloc>()
                ..add(AuthCheckSignInStatusEvent()),
            ),
            BlocProvider(
              create: (_) => getIt<AuthBloc>(),
            ),
            BlocProvider(
              create: (_) => getIt<UserTypeCubit>(),
            ),
          ],
          child: ConnectionListener(
            child: ScreenUtilInit(
                designSize: const Size(375, 812),
                builder: (context, _) {
              return BlocBuilder<ThemeBloc, ThemeState>(
                builder: (_, state) {
                    return MaterialApp(
                      debugShowCheckedModeBanner: false,
                      localizationsDelegates: context.localizationDelegates,
                      supportedLocales: context.supportedLocales,
                      locale: context.locale,
                      theme: AppTheme.data(state.isDarkMode),
                      navigatorKey: GlobalContext.navigatorKey,
                      builder: EasyLoading.init(),
                      routes: Routes.getRoutes(context),
                      home: BlocListener<UserTypeCubit, UserType>(
                          listener: (_, state) {
                            print('UserTypeCubit: $state');
                          },
                          child: AuthCheckScreen()),
                    );
                },
              );

            }),
            //),
          ),
        ),
      ),
    );
  }
}

