import 'package:jecpoapp/core/utils/date_format_util.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/messages/data/models/messages_model.dart';
import 'package:jecpoapp/features/messages/domain/cubit/messages_cubit.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ChatListView extends StatelessWidget {
  final List<MessagesModel> chatList;

  const ChatListView({super.key, required this.chatList});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessagesCubit, List<MessagesModel>>(
      builder: (context, state) {
        final bloc = context.read<MessagesCubit>();
        return chatList.isNotEmpty
            ? ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 15.h),
                separatorBuilder: (context, index) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: const Divider(color: Color(0xffE9E9E9)),
                ),
                itemCount: chatList.length,
                itemBuilder: (context, index) {
                  final item = chatList[index];
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () async {
                      Map<String, dynamic> arguments = {
                        'userId': item.user?.id,
                        'userName': item.user?.name ?? "${item.user?.firstName} ${item.user?.lastName}",
                        'userImage': item.user?.image,
                        'chatId' : item.chatId,
                        'userType' : 'vendor'
                      };
                      debugPrint(arguments.toString());
                      await Navigator.pushNamed(context, Routes.chatView,
                          arguments: arguments);
                     bloc.updateMessage(item);
                    },
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          Container(
                            height: 60.h,
                            width: 60.w,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            child: CustomImagePreview(
                              size: 65.r,
                              color: AppColors.grayE9E9E9,
                              isCircular: true,
                              item.user?.image ?? "",
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.user?.name ?? "${item.user?.firstName} ${item.user?.lastName}",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .labelSmall
                                      ?.copyWith(
                                          letterSpacing: 0),
                                ),
                                SizedBox(height: 5.h),
                                item.messageType == 2
                                    ? Row(
                                        children: [
                                          SvgPicture.asset(
                                            Assets.svg.icCameraOutlined.path,
                                            colorFilter: const ColorFilter.mode(
                                                Color(0xff167BF3),
                                                BlendMode.srcIn),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Text(
                                            'Sent you an picture',
                                            textAlign: TextAlign.start,
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                    color: const Color(
                                                        0xff167BF3)),
                                          ),
                                        ],
                                      )
                                    : Text(
                                        item.message!.trim(),
                                        style: Theme.of(context)
                                            .primaryTextTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: const Color(0xff353535),
                                            ),
                                      )
                              ],
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: item.unseenCount! > 0
                                ? MainAxisAlignment.end
                                : MainAxisAlignment.center,
                            children: [
                              Text(
                                DateFormatUtil.formatDateTime(
                                    DateTime.parse(item.createdAt!).toLocal()),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall,
                              ),
                              if (item.unseenCount! > 0) ...[
                                SizedBox(height: 10.h),
                                CircleAvatar(
                                  radius: 12.r,
                                  backgroundColor: AppColors.purple5A2550,
                                  child: Center(
                                      child: Text(
                                    item.unseenCount! > 99
                                        ? '99+'
                                        : item.unseenCount.toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 10.sp,
                                      color: Colors.white,
                                    ),
                                  )),
                                )
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            : const Center(
                child: Text("No messages available"),
              );
      },
    );
  }
}
