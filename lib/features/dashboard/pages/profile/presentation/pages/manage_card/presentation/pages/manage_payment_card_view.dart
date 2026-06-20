import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/payment_card_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/domain/bloc/card_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/presentation/widgets/add_card_sheet.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/presentation/widgets/payment_method_card.dart';

class ManagePaymentCardView extends StatefulWidget {
  const ManagePaymentCardView({super.key});

  @override
  State<ManagePaymentCardView> createState() => _ManagePaymentCardViewState();
}

class _ManagePaymentCardViewState extends State<ManagePaymentCardView> {
  List<PaymentCardModel>? cardList;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CardBloc>()..add(FetchPaymentCardsEvent()),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Payment Method',
          bottom: false,
          actions: BlocBuilder<CardBloc, CardState>(
            builder: (context, state) {
              return InkWell(
                  onTap: () async {
                    final bool result = await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        useSafeArea: true,
                        isDismissible: false,
                        useRootNavigator: true,
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(50.r))),
                        builder: (context) => AddCardPaymentSheet());
                    if (result) {
                      context.read<CardBloc>().add(FetchPaymentCardsEvent());
                    }
                  },
                  child: Text(
                    "Add New",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppColors.primaryColor),
                  ));
            },
          ),
        ),
        body: SafeArea(
          child: BlocConsumer<CardBloc, CardState>(
            listener: (context, state) {
              if (state is CardErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              } else if (state is DefaultErrorState) {
                EasyLoading.dismiss();
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              } else if (state is DefaultLoadingState) {
                EasyLoading.show(status: 'Please wait...');
              } else if (state is CardSuccessState) {
                cardList = state.cardList;
              } else if (state is DefaultSuccessState) {
                EasyLoading.dismiss();
                cardList?.forEach((e) {
                  e.isDefault = 0;
                  if (e.id == state.cardId) {
                    e.isDefault = 1;
                  }
                });
              }
            },
            builder: (context, state) {
              final bloc = context.read<CardBloc>();
              if (state is CardLoadingState) {
                return paymentCardShimmer();
              }
              return (cardList != null && cardList!.isNotEmpty)
                  ? ListView.separated(
                      separatorBuilder: (context, index) => SizedBox(
                        height: 10.h,
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 10.h),
                      itemCount: cardList!.length,
                      itemBuilder: (context, index) {
                        final item = cardList![index];
                        return PaymentMethodCard(
                          image: item.cardImage ?? "",
                          label: item.cardType ?? "",
                          subtitle: item.cardHolderName ?? "",
                          isSelected: item.isDefault == 1 ? true : false,
                          onTap: () {
                            if (item.isDefault == 0) {
                              bloc.add(
                                  MakeDefaultCardEvent(cardId: item.id ?? ""));
                            }
                          },
                        );
                      },
                    )
                  : Center(child: const Text('Card list is empty'));
            },
          ),
        ),
      ),
    );
  }
}
