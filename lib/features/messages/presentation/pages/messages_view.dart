import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/messages/data/models/messages_model.dart';
import 'package:jecpoapp/features/messages/domain/cubit/messages_cubit.dart';
import 'package:jecpoapp/features/messages/presentation/widgets/chat_list_view.dart';

class MessagesView extends StatelessWidget {
  MessagesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MessagesCubit(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Messages',
          // actions: InkWell(
          //   onTap: () {}, //_markAllAsRead(),
          //   child: Text(
          //     "Read All",
          //     style: Theme.of(context)
          //         .textTheme
          //         .labelSmall
          //         ?.copyWith(color: AppColors.dark565656),
          //   ),
          // ),
        ),
        body: BlocBuilder<MessagesCubit, List<MessagesModel>>(
          builder: (context, state) {
            final bloc = context.read<MessagesCubit>();
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
                  child: CustomTextField(
                    prefix: Assets.svg.search.path,
                    withDebounce: true,
                    hintText: 'Search',
                    onChanged: (value) {
                      bloc.searchMessages(value);
                    },
                  ),
                ),
                SizedBox(height: 15.h),
                StreamBuilder<String>(
                  stream: bloc.searchStream,
                  builder: (context, searchSnapshot) {
                    final searchQuery = searchSnapshot.data ?? '';
                    if (searchQuery.isEmpty) {
                      return Expanded(
                        child: Column(
                          children: [
                            Expanded(
                              child: StreamBuilder<List<MessagesModel>>(
                                stream: bloc.messagesStream,
                                builder: (context, snapshot) {
                                  print(snapshot.data.toString());
                                  List<MessagesModel> messageList =
                                      snapshot.data ?? [];
                                  if (snapshot.connectionState ==
                                          ConnectionState.waiting ||
                                      !snapshot.hasData) {
                                    return const Center(
                                        child: CircularProgressIndicator());
                                  } else if (snapshot.hasError) {
                                    return const Center(
                                        child: Text('Error loading messages'));
                                  } else if (snapshot.data!.isEmpty) {
                                    return const Center(
                                        child: Text('No messages available'));
                                  } else {
                                    return ChatListView(chatList: messageList);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      // Show search results
                      return Expanded(
                        child: StreamBuilder<List<MessagesModel>>(
                          stream: bloc.filteredMessagesStream,
                          builder: (context, snapshot) {
                            final searchMessages = snapshot.data ?? [];
                            if (snapshot.connectionState ==
                                    ConnectionState.waiting ||
                                !snapshot.hasData) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            } else if (snapshot.hasError) {
                              return const Center(
                                  child: Text('Error loading messages'));
                            } else if (snapshot.data!.isEmpty) {
                              return const Center(
                                  child: Text('No messages available'));
                            } else {
                              return ChatListView(chatList: searchMessages);
                            }
                          },
                        ),
                      );
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
