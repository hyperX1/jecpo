import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/dispute_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/domain/bloc/dispute_list_bloc/dispute_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/presentation/widgets/disputed_product_card.dart';

class DisputeCenterView extends StatefulWidget {
  const DisputeCenterView({super.key});

  @override
  State<DisputeCenterView> createState() => _DisputeCenterViewState();
}

class _DisputeCenterViewState extends State<DisputeCenterView> {
  final PagingController<int, DisputeModel> _pagingActiveController =
      PagingController(firstPageKey: 1);
  final PagingController<int, DisputeModel> _pagingClosedController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingActiveController.addPageRequestListener((pageKey) {
      getIt<DisputeBloc>().add(
        FetchDisputedActiveProductsEvent(
          page: pageKey,
          pagingController: _pagingActiveController,
          search: 'active',
        ),
      );
    });

    _pagingClosedController.addPageRequestListener((pageKey) {
      getIt<DisputeBloc>().add(
        FetchDisputedClosedProductsEvent(
          page: pageKey,
          pagingController: _pagingClosedController,
          search: 'closed',
        ),
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingActiveController.dispose();
    _pagingClosedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dispute Center',
        bottom: false,
      ),
      body: BlocProvider(
        create: (context) => getIt<DisputeBloc>(),
        child: BlocConsumer<DisputeBloc, DisputeState>(
          listener: (context, state) {
            if (state is DisputeErrorState) {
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
                            text: "Active",
                          ),
                          Tab(
                            text: "Close",
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(children: [
                        ///PENDING LIST
                        PagedListView.separated(
                          pagingController: _pagingActiveController,
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 25.h),
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          builderDelegate:
                              PagedChildBuilderDelegate<DisputeModel>(
                            itemBuilder: (context, item, index) {
                              return ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      SizedBox(height: 25.h),
                                  shrinkWrap: true,
                                  itemCount: item.orderedProducts!.length,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, newIndex) {
                                    final data =
                                        item.orderedProducts![newIndex];
                                    return DisputedProductCard(
                                      entity: data,
                                      orderStatus: item.orderStatus ?? "",
                                      disputeStatus: 'In Process',
                                    );
                                  });
                            },
                            noItemsFoundIndicatorBuilder: (context) {
                              return Center(
                                child: Text('No Active Disputes found'),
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
                          pagingController: _pagingClosedController,
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 25.h),
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          builderDelegate:
                              PagedChildBuilderDelegate<DisputeModel>(
                            itemBuilder: (context, item, index) {
                              return ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      SizedBox(height: 25.h),
                                  shrinkWrap: true,
                                  itemCount: item.orderedProducts!.length,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, newIndex) {
                                    final data =
                                        item.orderedProducts![newIndex];
                                    return DisputedProductCard(
                                      entity: data,
                                      orderStatus: item.orderStatus ?? "",
                                      disputeStatus: 'Closed',
                                    );
                                  });
                            },
                            noItemsFoundIndicatorBuilder: (context) {
                              return Center(
                                child: Text('No Closed Disputes found'),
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
