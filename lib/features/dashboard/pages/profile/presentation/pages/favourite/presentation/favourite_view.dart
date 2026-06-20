import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/product_list_tile.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/favourite/domain/bloc/favourite_bloc.dart';

class FavouriteView extends StatefulWidget {
  const FavouriteView({super.key});

  @override
  State<FavouriteView> createState() => _FavouriteViewState();
}

class _FavouriteViewState extends State<FavouriteView> {

  final PagingController<int, BestProductModel> _pagingController = PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      myListener(pageKey);
    });
    super.initState();
  }

  void myListener(int pageKey) {
    getIt<FavouriteBloc>().add(
      FetchProductsEvent(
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
    _pagingController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Favourite items',
      ),
      body:  Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: BlocProvider(
          create: (context) => getIt<FavouriteBloc>(),
          child: BlocConsumer<FavouriteBloc, FavouriteState>(
            listener: (context, state) {
              if (state is FavouriteProductErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              } else if (state is RemoveErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              } else if(state is RemoveSuccessState){
                _pagingController.refresh();
              }
            },
            builder: (context, state) {
              final bloc = context.read<FavouriteBloc>();
              return PagedGridView(
                pagingController: _pagingController,
                shrinkWrap: true,
                cacheExtent: 2,
                showNewPageErrorIndicatorAsGridChild: false,
                showNewPageProgressIndicatorAsGridChild: false,
                showNoMoreItemsIndicatorAsGridChild: false,
                padding: EdgeInsets.all(10.r),
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 20,
                    mainAxisExtent: 250),
                builderDelegate:
                PagedChildBuilderDelegate<BestProductModel>(
                  itemBuilder: (context, item, index) {
                    return ProductListTile(
                      product: item,
                      onTapFavourite: () {
                        bloc.add(RemoveFavourite(id: item.id!));
                      },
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
              );
            },
          ),
        ),
      ),
    );
  }
}
