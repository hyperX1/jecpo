import 'package:emoji_picker_flutter/emoji_picker_flutter.dart' as emoji;
import 'package:flutter/foundation.dart' as foundation;
import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/chat/bloc/chat_bloc.dart';
import 'package:jecpoapp/features/chat/components/chat_header.dart';
import 'package:jecpoapp/features/chat/components/receiver_tile.dart';
import 'package:jecpoapp/features/chat/components/sender_tile.dart';

class ChatScreen extends StatelessWidget {
  final int? chatId;
  final int userId;
  final String? userName;
  final String? userImage;
  final bool isMessageScreenRegistered;
  final String userType;
  const ChatScreen(
      {super.key,
        this.chatId,
      this.userImage,
      this.userName,
      this.isMessageScreenRegistered = true,
        required this.userType,
      required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatBloc>(
      create: (context) => ChatBloc()..setChatId(chatId, userId,userType,isMessageScreenRegistered),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<ChatBloc, ChatState>(
          builder: (ctx, state) {
            final bloc = ctx.read<ChatBloc>();
            return SafeArea(
              child: Column(
                children: [
                  ChatHeader(
                    name: userName,
                    image: userImage,
                    onTap: () async {
                      await Navigator.pushNamed(context, Routes.chatFilterView);
                      bloc.userModel = await LocalStorageHelper().retrieveUser();
                    },
                  ),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        bloc.hideEmojiKeyboard();
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: state is LoadingState
                                  ? const Center(
                                      child:
                                          CircularProgressIndicator.adaptive())
                                  : Stack(
                                children: [
                                  ListView.separated(
                                    controller: bloc.scrollController,
                                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 24.w),
                                    itemBuilder: (ctx, i) {
                                      final message = bloc.messages.reversed.toList()[i];
                                      final currentUser = bloc.userModel;
                                      final isCurrentUserMessage = currentUser!.id == message.senderId;

                                      if (message.messageType == 1) {
                                        return isCurrentUserMessage
                                            ? SenderTile(
                                          content: message.message?.trim() ?? "",
                                          date: message.createdAt!,
                                        )
                                            : ReceiverTile(
                                          content: message.message?.trim() ?? "",
                                          date: message.createdAt!,
                                        );
                                      }
                                      if (message.messageType == 2) {
                                        return Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: isCurrentUserMessage
                                              ? MainAxisAlignment.end
                                              : MainAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 100.h,
                                              width: 100.h,
                                              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10.r),
                                                image: DecorationImage(
                                                  image: NetworkImage(message.filePath!),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      return Container();
                                    },
                                    separatorBuilder: (ctx, i) => SizedBox(height: 10.h),
                                    itemCount: bloc.messages.reversed.length,
                                  ),
                                  StreamBuilder<bool>(
                                    stream: bloc.showScrollButtonStream,
                                    builder: (context, snapshot) {
                                      final showScrollButton = snapshot.data ?? false;
                                      return showScrollButton
                                          ? Positioned(
                                        bottom: 10,
                                        right: 10,
                                        child: InkWell(
                                          onTap: () {
                                            bloc.scrollController.animateTo(
                                              bloc.scrollController.position.maxScrollExtent,
                                              duration: Duration(milliseconds: 500),
                                              curve: Curves.fastOutSlowIn,
                                            );
                                          },
                                          child: CircleAvatar(
                                            backgroundColor: AppColors.primaryColor,
                                            child: SvgPicture.asset(Assets.svg.icFastForwardDown.path),
                                          ),
                                        ),
                                      )
                                          : SizedBox.shrink();
                                    },
                                  ),
                                ],
                              )
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Container(
                            color: AppColors.grayF5F5F5,
                            padding: EdgeInsets.symmetric(
                                horizontal: 15.w, vertical: 10.h),
                            child: Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 40.h,
                                    child: CustomTextField(
                                      scrollController: bloc.textFieldScrollController,
                                      controller: bloc.controller,
                                      fillColor: AppColors.grayF8F8F8,
                                      contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                                      firstSuffix: Assets.svg.icSmiley.path,
                                      suffixTap: () => bloc.toggleEmojiKeyboard(),
                                      onTapOutside: (pointer) => bloc.hideEmojiKeyboard(),
                                      hintText: 'Type a message ...',
                                      onChanged: (value) {
                                        final sanitizedValue = Util.sanitizeInput(
                                          input: value,
                                          isPhoneNumber: bloc.userModel!.isPhoneNumber!,
                                          isLinks: bloc.userModel!.isLinks!,
                                          isExchangeEmail: bloc.userModel!.isExchangeEmail!,
                                        );

                                        if (value != sanitizedValue) {
                                          bloc.controller.text = sanitizedValue;
                                          bloc.controller.selection = TextSelection.fromPosition(
                                            TextPosition(offset: sanitizedValue.length),
                                          );
                                        }
                                      },
                                    ),

                                  ),
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                InkWell(
                                    onTap: () async {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          backgroundColor:
                                          AppColors.primaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(18.r),
                                          ),
                                          title: Column(
                                            children: [
                                              AppButtonWidget(
                                                  label: 'Open Camera',
                                                  color: Colors.white,
                                                  textColor: AppColors
                                                      .primaryColor,
                                                  callback: () async {
                                                    Navigator.pop(context);
                                                    String? image = await Util
                                                        .openCameraOrGallery(
                                                        pickerType:
                                                        'camera');
                                                    if(image != null){
                                                      await bloc.openCamera(image);
                                                    }
                                                  }),
                                              SizedBox(
                                                height: 20.h,
                                              ),
                                              AppButtonWidget(
                                                  label:
                                                  'Upload from Gallery',
                                                  color: Colors.white,
                                                  textColor: AppColors
                                                      .primaryColor,
                                                  callback: () async {
                                                    Navigator.pop(context);
                                                    String? image = await Util
                                                        .openCameraOrGallery(
                                                        pickerType:
                                                        'gallery');
                                                    if(image != null){
                                                      await bloc.openCamera(image);
                                                    }
                                                  }),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                    child: SvgPicture.asset(
                                      Assets.svg.icCameraOutlined.path,
                                    ),
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                IconButton(onPressed: bloc.sendMessage, icon: Icon(Icons.send_outlined))

                              ],
                            ),
                          ),
                          Offstage(
                            offstage: bloc.emojiNotShowing,
                            child: emoji.EmojiPicker(
                              textEditingController: bloc.controller,
                              scrollController: bloc.textFieldScrollController,
                              config: emoji.Config(
                                height: 256,
                                checkPlatformCompatibility: true,
                                emojiViewConfig: emoji.EmojiViewConfig(
                                  emojiSizeMax: 28 *
                                      (foundation.defaultTargetPlatform ==
                                              TargetPlatform.iOS
                                          ? 1.2
                                          : 1.0),
                                ),
                                skinToneConfig: const emoji.SkinToneConfig(),
                                categoryViewConfig:
                                    const emoji.CategoryViewConfig(),
                                bottomActionBarConfig:
                                    const emoji.BottomActionBarConfig(),
                                searchViewConfig:
                                    const emoji.SearchViewConfig(),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          },
          listener: (context, state) {
            final bloc = context.read<ChatBloc>();

            Future.delayed(
                Durations.long4,
                () => bloc.scrollController.animateTo(
                      bloc.scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ));
          },
        ),
      ),
    );
  }
}
