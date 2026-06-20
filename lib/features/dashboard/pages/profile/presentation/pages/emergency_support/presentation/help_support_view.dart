import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/emergency_support/domain/bloc/support_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpAndSupportView extends StatelessWidget {
  static const id = '/helpAndSupportScreen';

  const HelpAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Customer Services',
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Column(
            children: [
              const Spacer(),
              SvgPicture.asset(Assets.svg.icWarning.path),
              SizedBox(
                height: 10.h,
              ),
              Text(
                'Emergency Support?',
                style: Theme
                    .of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: AppColors.redDD1E26),
              ),
              SizedBox(
                height: 10.h,
              ),
              Text(
                'Please feel free to call us or email us, We’ll surely try to connect you as soon as possible',
                textAlign: TextAlign.center,
                style: Theme
                    .of(context)
                    .primaryTextTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.dark323232),
              ),
              const Spacer(),
              BlocProvider(
                create: (context) =>
                getIt<SupportBloc>()
                  ..add(GetAdminDetailsEvent()),
                child: BlocConsumer<SupportBloc, SupportState>(
                  listener: (context, state) {
                    if (state is SupportErrorState) {
                      AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
                    }
                  },
                  builder: (context, state) {
                    if(state is SupportLoadingState){
                      return boxShimmer(height: 40,width: double.maxFinite);
                    }else if(state is SupportSuccessState){
                      final userModel = state.userModel;
                      return AppButtonWidget(
                        label: 'Live Chat',
                        callback: () {
                          Map<String, dynamic> arguments = {
                            'userId': userModel.id,
                            'userName': userModel.name ?? "${userModel.firstName} ${userModel.lastName}",
                            'userImage': userModel.image,
                            'chatId': null,
                            'userType': 'admin',
                            'isMessageScreenRegistered': false
                          };
                          Navigator.pushNamed(
                              context, Routes.chatView,
                              arguments: arguments);
                        },
                      );
                    }else{
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              AppButtonWidget(
                label: 'Email Us',
                callback: () async {
                  final email = Uri(
                    scheme: 'mailto',
                    path: 'codoweb.tech@gmail.com',
                    query: 'subject=Hello&body=Test',
                  );
                  await launchUrl(email);
                },
              ),
              SizedBox(
                height: 10.h,
              ),
              AppButtonWidget(
                label: 'Call Us',
                callback: () async {
                  final Uri launchUri = Uri(
                    scheme: 'tel',
                    path: '9211122233344',
                  );
                  await launchUrl(launchUri);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
