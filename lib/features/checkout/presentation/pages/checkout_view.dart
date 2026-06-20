import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/address_model.dart';
import 'package:jecpoapp/features/checkout/data/models/checkout_model.dart';
import 'package:jecpoapp/features/checkout/data/models/order_detail_model.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/address_bloc/address_bloc.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/order_details_bloc/order_detail_bloc.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/payment_bloc/payment_bloc.dart';
import 'package:jecpoapp/features/checkout/presentation/widgets/address_tile.dart';
import 'package:jecpoapp/features/checkout/presentation/widgets/order_summary_widget.dart';
import 'package:jecpoapp/features/checkout/presentation/widgets/payment_selection_widget.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key, this.code});
  final String? code;

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  OrderDetailModel? _cart;
  final ValueNotifier<AddressModel> _selectedAddress = ValueNotifier(AddressModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Checkout',
      ),
      body: BlocProvider(
        create: (context) =>
            getIt<OrderDetailBloc>()..add(FetchOrderDetailsEvent()),
        child: BlocConsumer<OrderDetailBloc, OrderDetailState>(
          listener: (context, state) {
            if (state is OrderDetailErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            if (state is OrderDetailLoadingState) {
              return checkoutShimmer();
            } else if (state is OrderDetailSuccessState) {
              _cart = state.orderDetails;
            }
            return _cart != null
                ? Column(children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Delivery Address",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            Text(
                              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      color: AppColors.dark565656,
                                      letterSpacing: 0),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            if (state is OrderDetailSuccessState) ...[
                              BlocProvider(
                                create: (context) => getIt<AddressBloc>()
                                  ..add(FetchAddressEvent()),
                                child: BlocConsumer<AddressBloc, AddressState>(
                                  listener: (context, state) {
                                    if (state is GetAddressErrorState) {
                                      AppSnackBar.showErrorMessage(
                                          state.failure?.message ?? 'Error');
                                    }
                                  },
                                  builder: (context, state) {
                                    final bloc = context.read<AddressBloc>();
                                    if (state is GetAddressLoadingState) {
                                      return addressShimmer();
                                    } else if (state
                                        is GetAddressSuccessState) {
                                      final addresses = state.addressList;
                                      return Column(
                                        children: [
                                          ListView.separated(
                                            shrinkWrap: true,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 10.h),
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            separatorBuilder:
                                                (context, index) => SizedBox(
                                              height: 10.h,
                                            ),
                                            itemCount: addresses.length,
                                            itemBuilder: (context, index) {
                                              final item = addresses[index];
                                              return ValueListenableBuilder<AddressModel>(
                                                valueListenable: _selectedAddress,
                                                builder: (context, selectedAddress, _) {
                                                  final isSelected = selectedAddress == item;
                                                  return AddressTile(
                                                    address: item,
                                                    isSelected: isSelected,
                                                    onTapEdit: () async {
                                                      await Navigator.pushNamed(
                                                        context,
                                                        Routes.addDeliveryAddressView,
                                                        arguments: {'is_edit_model': item},
                                                      );
                                                      bloc.add(FetchAddressEvent());
                                                    },
                                                    onTap: () {
                                                      _selectedAddress.value = item;
                                                    },
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                          CustomTextField(
                                            hintText: 'Add Delivery Address',
                                            fillColor: Colors.white,
                                            customSuffix: CircleAvatar(
                                              radius: 20,
                                              backgroundColor:
                                                  AppColors.primaryColor,
                                              child: Icon(
                                                Icons.my_location_rounded,
                                                color: Colors.white,
                                              ),
                                            ),
                                            readOnly: true,
                                            onTap: () async {
                                              await Navigator.pushNamed(
                                                  context,
                                                  Routes
                                                      .addDeliveryAddressView);
                                              bloc.add(FetchAddressEvent());
                                            },
                                          ),
                                          SizedBox(
                                            height: 20.h,
                                          ),
                                        ],
                                      );
                                    } else {
                                      return const SizedBox.shrink();
                                    }
                                  },
                                ),
                              ),
                            ],
                            Text(
                              "Order Details",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            Text(
                              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      color: AppColors.dark565656,
                                      letterSpacing: 0),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ListView.separated(
                                separatorBuilder: (context, index) => SizedBox(
                                      height: 10.h,
                                    ),
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: _cart!.cart!.length,
                                itemBuilder: (context, index) {
                                  final item = _cart!.cart![index];
                                  return ProductItemWidget(
                                    cart: item,
                                  );
                                }),
                            SizedBox(
                              height: 20.h,
                            ),
                            Text(
                              "Order Summary",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            OrderSummaryWidget(cart: _cart!),
                          ],
                        ),
                      ),
                    ),
                    BlocProvider(
                      create: (context) =>
                          getIt<PaymentBloc>()..add(FetchPaymentCardsEvent()),
                      child: BlocConsumer<PaymentBloc, PaymentState>(
                        listener: (context, state) {
                          if (state is PaymentErrorState) {
                            AppSnackBar.showErrorMessage(
                                state.failure?.message ?? 'Error');
                          }
                        },
                        builder: (context, state) {
                          if (state is PaymentLoadingState) {
                            return boxShimmer(
                                width: double.maxFinite, height: 50);
                          } else if (state is PaymentSuccessState) {
                            final cardList = state.cardList;
                            return PaymentSelectionWidget(
                              model: cardList,
                              totalPrice:
                                  _cart!.cartTotalAfterPromo?.toString() ??
                                      _cart!.cartTotal.toString(),
                              onSelectedCard: (card){
                                if(_selectedAddress.value.address !=null && _selectedAddress.value.address!.isNotEmpty){
                                  final model = CheckoutModel(
                                    shippingAddressId: _selectedAddress.value.id,
                                    totalAmount: _cart?.cartTotal,
                                    promoAmount: _cart?.cartTotalAfterPromo ?? 0,
                                    paymentType: card.cardType == 'Cash' ? 'cash' : 'card',
                                    promoCode: widget.code,
                                    cardId: card.id
                                  );
                                  Navigator.pushNamed(context, Routes.courierView,arguments: {
                                    'checkout' : model
                                  });
                                }else{
                                  AppSnackBar.showErrorMessage('Please select or add address');
                                }
                              },
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                  ])
                : const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
