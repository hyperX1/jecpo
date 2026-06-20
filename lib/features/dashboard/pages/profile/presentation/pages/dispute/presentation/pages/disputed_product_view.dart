import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/dispute_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/media_file_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/domain/bloc/dispute_product_bloc/dispute_product_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/presentation/widgets/disputed_product_card.dart';

class DisputedProductView extends StatefulWidget {
  final Cart orderEntity;
  final String orderId;
  final String orderStatus;
  const DisputedProductView(
      {super.key,
      required this.orderEntity,
      required this.orderId,
      required this.orderStatus});

  @override
  State<DisputedProductView> createState() => _DisputedProductViewState();
}

class _DisputedProductViewState extends State<DisputedProductView> {
  final _reasonController = TextEditingController();

  final _descriptionController = TextEditingController();

  final ValueNotifier<List<MediaFile>> _mediaNotifier = ValueNotifier([]);

  @override
  void dispose() {
    _reasonController.dispose();
    _descriptionController.dispose();
    _mediaNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dispute Product',
      ),
      body: BlocProvider(
        create: (context) => getIt<DisputeProductBloc>(),
        child: BlocConsumer<DisputeProductBloc, DisputeProductState>(
          listener: (context, state) {
            if (state is AddDisputeErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is AddDisputeSuccessState) {
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            final bloc = context.read<DisputeProductBloc>();
            return SafeArea(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                children: [
                  Text(
                    "Order ID - ${widget.orderId}",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.dark323232),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  DisputedProductCard(
                    entity: widget.orderEntity,
                    orderStatus: widget.orderStatus,
                    disputeStatus: 'Return Product',
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Returned QTY -1 ",
                        style: Theme.of(context).primaryTextTheme.titleSmall,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(Assets.svg.icExclamation.path),
                          SizedBox(
                            width: 5.w,
                          ),
                          Text("View Returned policy",
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .titleSmall
                                  ?.copyWith(color: AppColors.primaryColor))
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    "Return Request Details",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Text(
                    "Reason for Return",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.dark323232),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  CustomTextField(
                      controller: _reasonController,
                      hintText: 'Item or Product Defective'),
                  SizedBox(
                    height: 15.h,
                  ),
                  Text(
                    "More Details",
                    style: Theme.of(context)
                        .primaryTextTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.dark323232),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  CustomTextField(
                    hintText: 'Add Details',
                    controller: _descriptionController,
                    maxLines: 4,
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Add Image and Video",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.dark323232),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () async {
                      if (_mediaNotifier.value.length >= 5) {
                        AppSnackBar.showErrorMessage(
                            'You can only upload up to 5 media files.');
                        return;
                      }
                      final result = await Util.pickMedia();
                      if (result != null) {
                        if (Util.checkVideoExtension(result.extension!)) {
                          final thumbnailPath =
                              await Util.getVideoThumbnail(result.path!);
                          _mediaNotifier.value = [
                            ..._mediaNotifier.value,
                            MediaFile(
                              file: File(thumbnailPath!),
                              originalFile: File(result.path!),
                              isVideo: true,
                            ),
                          ];
                        } else {
                          _mediaNotifier.value = [
                            ..._mediaNotifier.value,
                            MediaFile(
                              file: File(result.path!),
                              originalFile: File(result.path!),
                              isVideo: false,
                            ),
                          ];
                        }
                      }
                    },
                    child: DottedBorder(
                      color: AppColors.primaryColor,
                      borderType: BorderType.RRect,
                      dashPattern: [8, 4],
                      radius: Radius.circular(18.r),
                      padding: EdgeInsets.zero,
                      strokeWidth: 1,
                      child: Container(
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18.r),
                          color: AppColors.purpleDFD7DE,
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(Assets.svg.icGallery.path),
                            SizedBox(
                              height: 5.h,
                            ),
                            Text(
                              "Upload image or video",
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.dark323232),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  ValueListenableBuilder<List<MediaFile>>(
                    valueListenable: _mediaNotifier,
                    builder: (context, mediaList, child) {
                      return Padding(
                        padding: EdgeInsets.only(top: 20.h),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 15,
                            children: mediaList.map((media) {
                              return Stack(
                                clipBehavior: Clip.none,
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 55.w,
                                    height: 55.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(
                                          color: AppColors.primaryColor),
                                      image: DecorationImage(
                                        image: FileImage(media
                                            .file), // Use the thumbnail or image for UI
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  if (media.isVideo)
                                    ClipRect(
                                      child: BackdropFilter(
                                        filter: ImageFilter.blur(
                                            sigmaX: 10.0, sigmaY: 10.0),
                                        child: Container(
                                          width: 20.0,
                                          height: 20.0,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300
                                                .withOpacity(0.5),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            Icons.play_arrow,
                                            size: 14.w,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  Positioned(
                                    top: -5,
                                    right: -10,
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () {
                                        _mediaNotifier.value = _mediaNotifier
                                            .value
                                            .where(
                                                (mediaFile) => mediaFile != media)
                                            .toList();
                                      },
                                      child: CircleAvatar(
                                        backgroundColor: AppColors.purpleDFD7DE,
                                        radius: 12.r,
                                        child: Icon(
                                          Icons.close,
                                          color: AppColors.primaryColor,
                                          size: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  AppButtonWidget(
                    label: 'Continue',
                    isLoading: state is AddDisputeLoadingState,
                    callback: () {
                      final List<File> mediaFiles = _mediaNotifier.value
                          .map((media) => media.originalFile)
                          .toList();
                      bloc.add(
                        AddDisputeEvent(
                          model: DisputeProductModel(
                            orderId: widget.orderId,
                            reason: _reasonController.text,
                            description: _descriptionController.text,
                            images:
                                mediaFiles, // Includes both images and videos
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
