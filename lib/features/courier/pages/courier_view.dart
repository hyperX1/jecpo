import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/checkout_model.dart';
import 'package:jecpoapp/features/courier/data/models/courier_model.dart';
import 'package:jecpoapp/features/courier/data/models/place_order_model.dart';
import 'package:jecpoapp/features/courier/domain/bloc/courier_bloc.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class CourierView extends StatefulWidget {
  final CheckoutModel checkoutModel;
  const CourierView({super.key, required this.checkoutModel});

  @override
  State<CourierView> createState() => _CourierViewState();
}

class _CourierViewState extends State<CourierView> {
  final _searchController = TextEditingController();
  final PagingController<int, CourierModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      myListener(pageKey);
    });
    super.initState();
  }

  void myListener(int pageKey) {
    getIt<CourierBloc>().add(
      FetchCourierServicesEvent(
        page: pageKey,
        query: _searchController.text,
        pagingController: _pagingController,
      ),
    );
  }

  @override
  void dispose() {
    _pagingController.removePageRequestListener((pageKey) {
      myListener(pageKey);
    });
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Select Courier Service',
      ),
      body: BlocProvider(
        create: (context) => getIt<CourierBloc>(),
        child: BlocConsumer<CourierBloc, CourierState>(
          listener: (context, state) {
            if (state is CourierErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is PlaceOrderErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is PlaceOrderSuccessState) {
              AppSnackBar.showMessage(state.data['message'] ?? 'Error');
              Navigator.pushNamedAndRemoveUntil(context,
                  Routes.checkoutSuccessfulView, (route) => route.isFirst,
                  arguments: {'products': state.data['products']});
            }
          },
          builder: (context, state) {
            final bloc = context.read<CourierBloc>();
            if (state is CourierLoadingState) {
              return courierShimmer();
            }
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _searchController,
                      hintText: 'Search Courier Service',
                      fillColor: Colors.white,
                      withDebounce: true,
                      onChanged: (value) {
                        _pagingController.refresh();
                      },
                    ),
                    SizedBox(height: 20.h),
                    Expanded(
                      child: PagedListView.separated(
                        pagingController: _pagingController,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 25.h),
                        builderDelegate:
                            PagedChildBuilderDelegate<CourierModel>(
                          itemBuilder: (context, item, index) {
                            return Row(
                              children: [
                                Container(
                                  height: 70.h,
                                  width: 70.w,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        spreadRadius: 3,
                                        blurRadius: 10,
                                      )
                                    ],
                                  ),
                                  child: Center(
                                      child:
                                          CustomImagePreview(item.image ?? "")),
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item.name ?? "",
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium),
                                      Text(
                                        item.address ?? "",
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .bodySmall
                                            ?.copyWith(
                                                color: AppColors.dark565656),
                                      ),
                                    ],
                                  ),
                                ),
                                CustomCircularCheckbox(
                                  unSelectedColor: AppColors.grayD9D9D9,
                                  selectedColor: AppColors.green1ABF17,
                                  value: item.isSelected ?? false,
                                  onChanged: (newValue) {
                                    for (var courier
                                        in _pagingController.itemList!) {
                                      courier.isSelected = false;
                                    }
                                    item.isSelected = newValue;
                                    _pagingController.notifyListeners();
                                    widget.checkoutModel.courierServiceId =
                                        item.id;
                                  },
                                ),
                              ],
                            );
                          },
                          firstPageProgressIndicatorBuilder: (context) {
                            return courierShimmer();
                          },
                          newPageProgressIndicatorBuilder: (context) => Padding(
                            padding: EdgeInsets.all(5),
                            child: Center(
                              child: SizedBox(
                                width: 15.0,
                                height: 15.0,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.0,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    AppButtonWidget(
                      label: 'Place Order',
                      isLoading: (state is PlaceOrderLoadingState),
                      callback: () => widget.checkoutModel.courierServiceId !=
                              null
                          ? bloc.add(
                              PlaceOrderEvent(
                                model: PlaceOrderModel(
                                  shippingAddressId:
                                      widget.checkoutModel.shippingAddressId,
                                  totalAmount: widget.checkoutModel.totalAmount,
                                  courierServiceId:
                                      widget.checkoutModel.courierServiceId,
                                  promoAmount: widget.checkoutModel.promoAmount,
                                  paymentType: widget.checkoutModel.paymentType,
                                  promoCode: widget.checkoutModel.promoCode,
                                  cardId: widget.checkoutModel.cardId,
                                ),
                              ),
                            )
                          : null,
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
