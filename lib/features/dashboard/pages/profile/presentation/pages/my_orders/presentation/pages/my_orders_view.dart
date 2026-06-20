import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/data/models/my_order_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/domain/bloc/my_order_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/presentation/widgets/order_details_sheet.dart';

class MyOrdersView extends StatefulWidget {
  const MyOrdersView({super.key});

  @override
  State<MyOrdersView> createState() => _MyOrdersViewState();
}

class _MyOrdersViewState extends State<MyOrdersView> {
  final PagingController<int, MyOrderModel> _pagingPendingController =
      PagingController(firstPageKey: 1);

  final PagingController<int, MyOrderModel> _pagingDeliveredController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingPendingController.addPageRequestListener((pageKey) {
      getIt<MyOrderBloc>().add(
        FetchPendingOrdersEvent(
          page: pageKey,
          pagingController: _pagingPendingController,
          status: 'pending',
        ),
      );
    });

    _pagingDeliveredController.addPageRequestListener((pageKey) {
      getIt<MyOrderBloc>().add(
        FetchDeliveredOrdersEvent(
          page: pageKey,
          pagingController: _pagingDeliveredController,
          status: 'delivered',
        ),
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingPendingController.dispose();
    _pagingDeliveredController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'My Orders',
      ),
      body: BlocProvider(
        create: (context) => getIt<MyOrderBloc>(),
        child: BlocConsumer<MyOrderBloc, MyOrderState>(
          listener: (context, state) {
            if (state is MyOrderErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    Container(
                      height: 40.h,
                      padding: EdgeInsets.all(4.r),
                      margin: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18.r),
                        color: AppColors.grayF5F5F5,
                      ),
                      child: TabBar(
                        padding: EdgeInsets.zero,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorColor: Colors.transparent,
                        dividerColor: Colors.transparent,
                        labelStyle: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(height: 0),
                        unselectedLabelStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(height: 0),
                        labelColor: Colors.white,
                        unselectedLabelColor: Theme.of(context).hintColor,
                        indicator: BoxDecoration(
                          borderRadius: BorderRadius.circular(18.r),
                          color: AppColors.primaryColor,
                        ),
                        tabs: const [
                          Tab(
                            text: "Pending",
                          ),
                          Tab(
                            text: "Delivered",
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(children: [
                        ///PENDING LIST
                        PagedListView.separated(
                          pagingController: _pagingPendingController,
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 25.h),
                          builderDelegate:
                              PagedChildBuilderDelegate<MyOrderModel>(
                            itemBuilder: (context, item, index) {
                              return ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  separatorBuilder: (context, index) =>
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                  itemCount: item.products!.length,
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  itemBuilder: (context, index) {
                                    final data = item.products![index];
                                    return OrderWidget(
                                        entity: data,
                                        orderStatus: item.orderStatus ?? "",
                                        onPressed: () {
                                          showModalBottomSheet(
                                              context: context,
                                              useSafeArea: true,
                                              isScrollControlled: true,
                                              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.vertical(top: Radius.circular(35.r))
                                              ),
                                              builder: (context) => OrderDetailsSheet(
                                                  orderId: item.orderId!
                                              ));
                                        });
                                  });
                            },
                            noItemsFoundIndicatorBuilder: (context) {
                              return Center(
                                child: Text('No Pending Orders found'),
                              );
                            },
                            firstPageProgressIndicatorBuilder: (context) {
                              return disputeShimmer();
                            },
                            newPageProgressIndicatorBuilder: (context) =>
                                Padding(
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

                        ///DELIVERED LIST
                        PagedListView.separated(
                          pagingController: _pagingDeliveredController,
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 25.h),
                          builderDelegate:
                              PagedChildBuilderDelegate<MyOrderModel>(
                            itemBuilder: (context, item, index) {
                              return ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  separatorBuilder: (context, index) =>
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                  itemCount: item.products!.length,
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  itemBuilder: (context, index) {
                                    final data = item.products![index];
                                    return OrderWidget(
                                      entity: data,
                                      orderStatus: item.orderStatus ?? "",
                                      onPressDispute: () => Navigator.pushNamed(
                                          context, Routes.disputedProductView,
                                          arguments: {
                                            'order_entity': data,
                                            'order_id': item.orderId.toString(),
                                            'order_status': item.orderStatus
                                          }),
                                      onPressed: () => Navigator.pushNamed(
                                          context, Routes.writeReviewView,
                                          arguments: {
                                            'order_entity': data,
                                            'order_status': item.orderStatus
                                          }),
                                    );
                                  });
                            },
                            noItemsFoundIndicatorBuilder: (context) {
                              return Center(
                                child: Text('No Delivered Orders found'),
                              );
                            },
                            firstPageProgressIndicatorBuilder: (context) {
                              return disputeShimmer();
                            },
                            newPageProgressIndicatorBuilder: (context) =>
                                Padding(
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
                      ]),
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
