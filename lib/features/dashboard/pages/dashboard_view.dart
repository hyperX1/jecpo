import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/domain/bloc/dahboard_bloc.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, int>(builder: (context, state) {
      final bloc = context.read<DashboardBloc>();

      return Scaffold(
        body: ValueListenableBuilder<int>(
          valueListenable: bloc.currentIndex,
          builder: (context, index, _) {
            return _getScreenForIndex(index);
          },
        ),
        bottomNavigationBar: ValueListenableBuilder<int>(
          valueListenable: bloc.currentIndex,
          builder: (context, currentIndex, _) {
            return Container(
              height: Platform.isIOS ? 90.h : 80.h,
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.only(
                  top: 10.h,
                  bottom: Platform.isIOS ? 0 : 10.h,
                  left: 20.w,
                  right: 20.w),
              decoration: BoxDecoration(
                  color: AppColors.grayFCFCFC,
                  border: Border(
                      top: BorderSide(color: AppColors.grayE9E9E9, width: 1))),
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BottomNavItem(
                      icon: Assets.svg.icHome.path,
                      text: "Home",
                      isSelected: currentIndex == 0,
                      onTap: () => setIndex(0),
                    ),
                    BottomNavItem(
                      icon: Assets.svg.icSearch.path,
                      text: "Search",
                      isSelected: currentIndex == 1,
                      onTap: () => setIndex(1),
                    ),
                    BottomNavItem(
                      icon: Assets.svg.icCart.path,
                      text: "Cart",
                      isSelected: currentIndex == 2,
                      onTap: () => setIndex(2),
                    ),
                    BottomNavItem(
                      icon: Assets.svg.icProfile.path,
                      text: "Account",
                      isSelected: currentIndex == 3,
                      onTap: () => setIndex(3),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _getScreenForIndex(int index) {
    switch (index) {
      case 0:
        return HomeView(
          onSearchTapped: () => setIndex(1),
          onCartTapped: () => setIndex(2),
        );
      case 1:
        return SearchView();
      case 2:
        return CartPage();
      case 3:
        return ProfileView();
      default:
        return Container();
    }
  }

  setIndex(int index) {
    context.read<DashboardBloc>().changePage(index);
  }
}
