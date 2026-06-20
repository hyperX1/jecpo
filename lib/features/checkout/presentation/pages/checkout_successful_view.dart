import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/domain/bloc/dahboard_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/domain/bloc/product_bloc/product_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/product_list_tile.dart';
import 'package:jecpoapp/widgets/outline_button_widget.dart';
import 'package:lottie/lottie.dart';

class CheckoutSuccessfulView extends StatefulWidget {
  final List<Cart> productModel;
  const CheckoutSuccessfulView({super.key, required this.productModel});

  @override
  State<CheckoutSuccessfulView> createState() => _CheckoutSuccessfulViewState();
}

class _CheckoutSuccessfulViewState extends State<CheckoutSuccessfulView>
    with TickerProviderStateMixin {
  late final AnimationController _celebrateController;
  late final AnimationController _cartController;
  final PagingController<int, BestProductModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();

    _pagingController.addPageRequestListener((pageKey) {
      myListener(pageKey);
    });
    _celebrateController = AnimationController(vsync: this);
    _cartController = AnimationController(vsync: this);
    _cartController.addListener(() {
      if (_cartController.value >= 0.9) {
        _cartController.stop();
      }
    });
  }

  void myListener(int pageKey) {
    getIt<ProductBloc>().add(
      FetchProductEvent(
        page: pageKey,
        pagingController: _pagingController,
      ),
    );
  }

  @override
  void dispose() {
    _celebrateController.dispose();
    _cartController.dispose();
    _pagingController.removePageRequestListener((pageKey) {
      myListener(pageKey);
    });
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Column(
                          children: [
                            Lottie.asset(
                              Assets.json.cart,
                              controller: _cartController,
                              height: 120.h,
                              width: 120.w,
                              onLoaded: (composition) {
                                _cartController
                                  ..duration = composition.duration
                                  ..forward();
                              },
                            ),
                            SizedBox(
                              height: 40.h,
                            ),
                            Text(
                              "Checkout Successfully",
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .headlineLarge,
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Text(
                              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.dark565656),
                            )
                          ],
                        ),
                        Lottie.asset(
                          Assets.json.successful,
                          height: 200.h,
                          width: double.maxFinite,
                          controller: _celebrateController,
                          onLoaded: (composition) {
                            _celebrateController
                              ..duration = composition.duration
                              ..forward();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(
                      "Order Details",
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.dark565656),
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
                        itemCount: widget.productModel.length,
                        itemBuilder: (context, index) {
                          final item = widget.productModel[index];
                          return ProductItemWidget(
                            cart: item,
                          );
                        }),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "More Items for you",
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        Text(
                          "See all",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.dark565656),
                        ),
                      ],
                    ),
                    PagedGridView(
                      pagingController: _pagingController,
                      shrinkWrap: true,
                      cacheExtent: 2,
                      showNewPageErrorIndicatorAsGridChild: false,
                      showNewPageProgressIndicatorAsGridChild: false,
                      showNoMoreItemsIndicatorAsGridChild: false,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 20,
                              mainAxisExtent: 250),
                      builderDelegate:
                          PagedChildBuilderDelegate<BestProductModel>(
                        itemBuilder: (context, item, index) {
                          return BlocProvider(
                            create: (context) => getIt<ProductBloc>(),
                            child: BlocBuilder<ProductBloc, ProductState>(
                              builder: (context, state) {
                                if (state is FavouriteSuccessState) {
                                  item = item.copyWith(
                                      isFavorite: state.isFavourite);
                                }
                                return ProductListTile(
                                  product: item,
                                  onTapFavourite: () {
                                    final itemIndex = _pagingController.itemList
                                        ?.indexOf(item);
                                    if (itemIndex != null && itemIndex != -1) {
                                      final updatedItem = item.copyWith(
                                          isFavorite: !item.isFavorite!);
                                      _pagingController.itemList?[itemIndex] =
                                          updatedItem;
                                      _pagingController.notifyListeners();
                                    }
                                    if (item.isFavorite == true) {
                                      getIt<ProductBloc>().add(
                                          RemoveProductFavourite(id: item.id!));
                                    } else {
                                      getIt<ProductBloc>().add(
                                          AddProductFavourite(id: item.id!));
                                    }
                                  },
                                );
                              },
                            ),
                          );
                        },
                        noItemsFoundIndicatorBuilder: (context) => const Center(
                          child: Text('No Products Found!'),
                        ),
                        firstPageProgressIndicatorBuilder: (context) {
                          return productGridShimmer();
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
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                        child: OutlineButtonWidget(
                      text: 'Continue Shopping',
                      onPressed: () {
                        context.read<DashboardBloc>().changePage(0);
                        GlobalContext.currentState?.pushNamedAndRemoveUntil(
                          Routes.dashboard,
                          (route) => false,
                        );
                      },
                    )),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                        child: AppButtonWidget(
                            label: 'View Order',
                            callback: () {
                            context.read<DashboardBloc>().changePage(0);
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                  Routes.myOrdersView,
                                  (route) => route.settings.name == Routes.dashboard);
                            }))
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
