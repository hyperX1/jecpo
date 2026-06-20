import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/domain/bloc/static_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/presentation/widgets/faq_widget.dart';

class FaqView extends StatelessWidget {
  const FaqView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        bottom: false,
      ),
      body: BlocProvider(
        create: (context) => getIt<StaticBloc>()..add(FaqsEvent()),
        child: BlocConsumer<StaticBloc, StaticState>(
          listener: (context, state) {
            if (state is StaticErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            if (state is StaticLoadingState) {
              return faqsShimmer();
            } else if (state is FaqsSuccessState) {
              return SafeArea(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "FAQ’s",
                        style: Theme.of(context).primaryTextTheme.headlineLarge,
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      Text(
                        "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                        style: Theme.of(context)
                            .primaryTextTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.dark565656),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Expanded(
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          separatorBuilder: (context, index) => SizedBox(
                            height: 10.h,
                          ),
                          itemCount: state.faqsList.length,
                          itemBuilder: (context, index) {
                            final item = state.faqsList[index];
                            return FaqWidget(
                                title: item.question ?? "",
                                content: item.answer ?? "");
                          },
                        ),
                      ),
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
