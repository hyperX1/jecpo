import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/domain/bloc/static_bloc.dart';

class TermsAndPrivacyView extends StatelessWidget {
  final bool isPrivacy;

  const TermsAndPrivacyView({super.key, this.isPrivacy = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: isPrivacy ? 'Privacy Policy' : 'Terms & Conditions',
      ),
      body: BlocProvider(
        create: (context) => getIt<StaticBloc>()
          ..add(
              isPrivacy ? PrivacyAndPolicyEvent() : TermsAndConditionsEvent()),
        child: BlocConsumer<StaticBloc, StaticState>(
          listener: (context, state) {
            if (state is StaticErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            if (state is StaticLoadingState) {
              return staticShimmer();
            } else if (state is StaticSuccessState) {
              return SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(10.r),
                  child: Column(
                    children: [
                      HtmlWidget(state.message),
                      if (!isPrivacy) ...[
                        SizedBox(
                          height: 10.h,
                        ),
                        AppButtonWidget(
                            label: 'I Agree',
                            callback: () => Navigator.pop(context))
                      ]
                    ],
                  ),
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
