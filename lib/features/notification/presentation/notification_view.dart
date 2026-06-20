import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/notification/data/models/notification_model.dart';
import 'package:jecpoapp/features/notification/domain/bloc/notification_bloc.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  final PagingController<int, NotificationModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      myListener(pageKey);
    });
    super.initState();
  }

  void myListener(int pageKey) {
    getIt<NotificationBloc>().add(
      FetchNotificationsEvent(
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
    return BlocProvider(
      create: (context) => getIt<NotificationBloc>(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Notifications',
          actions: BlocConsumer<NotificationBloc, NotificationState>(
            listener: (context, state) {
              if(state is MarkAllReadErrorState){
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
                EasyLoading.dismiss();
              }else if(state is MarkAllReadLoadingState){
                EasyLoading.show(status: 'Please Wait...');
              }else if(state is MarkAllReadSuccessState){
                AppSnackBar.showMessage(state.message);
                EasyLoading.dismiss();
                _pagingController.refresh();
              }
            },
            builder: (context, state) {
              final bloc = context.read<NotificationBloc>();
              return InkWell(
                onTap: () => bloc.add(MarkAllReadEvent()),
                child: Text(
                  "Read All",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: AppColors.dark565656),
                ),
              );
            },
          ),
        ),
        body: BlocConsumer<NotificationBloc, NotificationState>(
          listener: (context, state) {
            if (state is NotificationErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            return PagedListView.separated(
              pagingController: _pagingController,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              builderDelegate: PagedChildBuilderDelegate<NotificationModel>(
                itemBuilder: (context, item, index) {
                  return Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.all(15.r),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: item.isRead == 1
                            ? AppColors.grayF5F5F5
                            : AppColors.primaryColor),
                    child: Row(
                      children: [
                        CustomImagePreview(
                          item.notifyBy?.image ?? "",
                          size: 50.r,
                          color: AppColors.grayEBEBEB,
                          isCircular: true,
                        ),
                        SizedBox(
                          width: 12.w,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title ?? "",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: item.isRead == 1
                                          ? AppColors.dark323232
                                          : Colors.white,
                                    ),
                              ),
                              Text(
                                item.message ?? "",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: item.isRead == 1
                                          ? AppColors.dark565656
                                          : Colors.white,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                noItemsFoundIndicatorBuilder: (context) {
                  return Center(
                    child: Text("No Notifications Found"),
                  );
                },
                firstPageProgressIndicatorBuilder: (context) {
                  return paymentCardShimmer();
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
    );
  }
}
