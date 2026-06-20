import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/domain/bloc/my_cart_bloc/my_cart_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/domain/bloc/product_bloc/product_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/cart_item_widget.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/checkout_total_widget.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/product_list_tile.dart';

class CartPage extends StatefulWidget {
  const CartPage({
    super.key,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final PagingController<int, BestProductModel> _pagingController =
      PagingController(firstPageKey: 1);
  final _promoController = TextEditingController();
  MyCartModel? _cart;

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      myListener(pageKey);
    });
    super.initState();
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
    _pagingController.removePageRequestListener((pageKey) {
      myListener(pageKey);
    });
    _promoController.dispose();
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showBackButton: false,
        title: 'My Cart',
      ),
      body: BlocProvider(
        create: (context) => getIt<MyCartBloc>()..add(FetchMyCartEvent()),
        child: BlocConsumer<MyCartBloc, MyCartState>(
          listener: (context, state) {
            if (state is MyCartErrorState) {
              _cart = null;
            }
            if (state is QuantityErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
            if (state is PromoCodeErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            final bloc = context.read<MyCartBloc>();

            if (state is MyCartLoadingState) {
              return myCartShimmer();
            } else if (state is PromoCodeSuccessState) {
              _cart?.cartTotal = state.promoCode.promoDiscount;
            } else if (state is MyCartSuccessState) {
              _cart = state.myCart;
            }
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                    child: Column(
                      children: [
                        (_cart != null && _cart!.cart!.isNotEmpty)
                            ? ListView.separated(
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 10.h),
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: _cart!.cart!.length,
                                itemBuilder: (context, index) {
                                  final item = _cart!.cart![index];
                                  return CartItemWidget(
                                    cart: item,
                                    onQuantityChanged: (value) {
                                      Future.delayed(
                                          Duration(milliseconds: 500), () {
                                        bloc.add(UpdateQuantityEvent(
                                            productId: item.productId ?? 0,
                                            quantity: value));
                                      });
                                    },
                                  );
                                },
                              )
                            : Padding(
                                padding: EdgeInsets.symmetric(vertical: 20.h),
                                child: Center(
                                  child: Text(
                                    'Cart is Empty',
                                    style: Theme.of(context).primaryTextTheme.displayLarge,
                                  ),
                                ),
                              ),
                        if(_cart != null && _cart!.cart!.isNotEmpty)...[
                          SizedBox(height: 10.h),
                          CustomTextField(
                            controller: _promoController,
                            hintText: "Apply Promo Code",
                            textInputType: TextInputType.name,
                            customSuffix: AppButtonWidget(
                                width: 100.w,
                                radius: 12,
                                label: 'Apply',
                                isLoading: state is PromoCodeLoadingState,
                                callback: () {
                                  bloc.add(ApplyPromoCodeEvent(
                                      code: _promoController.text));
                                  _promoController.clear();
                                }),
                          ),
                          SizedBox(height: 10.h),
                        ],
                        Text(
                          "More Items for you",
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                        SizedBox(height: 5.h),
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
                                        final itemIndex = _pagingController
                                            .itemList
                                            ?.indexOf(item);
                                        if (itemIndex != null &&
                                            itemIndex != -1) {
                                          final updatedItem = item.copyWith(
                                              isFavorite: !item.isFavorite!);
                                          _pagingController
                                                  .itemList?[itemIndex] =
                                              updatedItem;
                                          _pagingController.notifyListeners();
                                        }
                                        if (item.isFavorite == true) {
                                          getIt<ProductBloc>().add(
                                              RemoveProductFavourite(
                                                  id: item.id!));
                                        } else {
                                          getIt<ProductBloc>().add(
                                              AddProductFavourite(
                                                  id: item.id!));
                                        }
                                      },
                                    );
                                  },
                                ),
                              );
                            },
                            noItemsFoundIndicatorBuilder: (context) =>
                                const Center(
                              child: Text('No Products Found!'),
                            ),
                            firstPageProgressIndicatorBuilder: (context) {
                              return productGridShimmer();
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
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                _cart != null
                    ? CheckoutTotalWidget(
                        cartModel: _cart!,
                        checkout: () async {
                          await Navigator.pushNamed(
                              context, Routes.checkoutScreen,
                              arguments: {'code': _promoController.text});
                          bloc.add(FetchMyCartEvent());
                          _pagingController.refresh();
                        })
                    : const SizedBox.shrink(),
              ],
            );
          },
        ),
      ),
    );
  }
}
