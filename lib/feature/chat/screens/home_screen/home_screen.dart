import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sao/feature/chat/bloc/chat_bloc.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/helper_functions.dart';
import 'package:sao/feature/chat/screens/conversation_screen.dart';
import 'package:sao/feature/chat/screens/group_chat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = ChatBloc();
        bloc.add(LoadChatsEvent());
        return bloc;
      },
      child: Scaffold(
        appBar: buildAppBar(context),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSearchBar(),
            buildFilterTabs(),
            const Divider(height: 1),
            Expanded(
              child: BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  if (state is ChatLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ChatError) {
                    return Center(child: Text('خطأ: ${state.message}'));
                  }
                  if (state is ChatLoaded) {
                    if (state.chats.isEmpty) {
                      return const Center(child: Text('لا توجد محادثات'));
                    }

                    return ListView.builder(
                      itemCount: state.chats.length,
                      itemBuilder: (context, index) {
                        final chat = state.chats[index] as Map<String, dynamic>;

                        // Detect type (works with current DM shape + groups if provided)
                        final bool isGroup =
                            (chat['type'] == 'group') ||
                            (chat['peerId'] == null && chat['groupId'] != null);

                        // Unified fields
                        final String id = isGroup
                            ? (chat['id'] ?? chat['groupId'] ?? '').toString()
                            : (chat['id'] ?? chat['peerId'] ?? '').toString();

                        final String name = isGroup
                            ? (chat['name'] ??
                                      chat['groupName'] ??
                                      'مجموعة بدون اسم')
                                  .toString()
                            : (chat['name'] ??
                                      chat['peerUsername'] ??
                                      'بدون اسم')
                                  .toString();

                        final String? avatarUrl =
                            (isGroup
                                    ? (chat['avatarUrl'] ??
                                          chat['groupAvatarUrl'])
                                    : (chat['avatarUrl'] ??
                                          chat['peerAvatarUrl']))
                                as String?;

                        final String lastContent = (chat['lastContent'] ?? '')
                            .toString();

                        final DateTime t =
                            DateTime.tryParse(
                              (chat['lastCreatedAt'] ?? '').toString(),
                            ) ??
                            DateTime.now();
                        final String time =
                            '${(t.hour % 12 == 0 ? 12 : t.hour % 12).toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')} ${t.hour >= 12 ? 'PM' : 'AM'}';

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage:
                                (avatarUrl != null && avatarUrl.isNotEmpty)
                                ? NetworkImage(avatarUrl)
                                : null,
                            child: (avatarUrl == null || avatarUrl.isEmpty)
                                ? Icon(isGroup ? Icons.groups : Icons.person)
                                : null,
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                time,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Text(
                            lastContent,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () {
                            if (id.isEmpty) return;
                            if (isGroup) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => GroupChatScreen(
                                    groupId: id,
                                    groupName: name,
                                    groupAvatarUrl: avatarUrl,
                                  ),
                                ),
                              );
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ConversationScreen(
                                    peerId: id,
                                    peerUsername: name,
                                    peerAvatarUrl: avatarUrl,
                                  ),
                                ),
                              );
                            }
                          },
                        );
                      },
                    );
                  }
                  return const Center(child: Text('لا توجد بيانات'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
