import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/domain/bloc/static_bloc.dart';

class RefundPolicyView extends StatelessWidget {
  const RefundPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Refund Policy',
      ),
      body: BlocProvider(
        create: (context) => getIt<StaticBloc>()..add(RefundPolicyEvent()),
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
                  child: HtmlWidget(state.message),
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
