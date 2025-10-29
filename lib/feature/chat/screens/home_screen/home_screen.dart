import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sao/feature/chat/bloc/chat_bloc.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/chat_tile.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/helper_functions.dart';
import 'package:sao/feature/chat/screens/conversation_screen.dart';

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

            Divider(height: 1),

            Expanded(
              child: BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  if (state is ChatLoading) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (state is ChatError) {
                    return Center(child: Text('خطأ: ${state.message}'));
                  }

                  if (state is ChatLoaded) {
                    if (state.chats.isEmpty) {
                      return Center(child: Text('لا توجد محادثات'));
                    }

                    return ListView.builder(
                      itemCount: state.chats.length,
                      itemBuilder: (context, index) {
                        final chat = state.chats[index] as Map<String, dynamic>;
                        final String? peerId = chat['peerId'] as String?;
                        final String peerName = (chat['peerUsername'] as String?) ?? 'بدون اسم';
                        final String? peerAvatar = chat['peerAvatarUrl'] as String?;
                        final String lastContent = (chat['lastContent'] as String?) ?? '';
                        final DateTime t = DateTime.tryParse((chat['lastCreatedAt'] ?? '').toString()) ?? DateTime.now();
                        final String time = '${(t.hour % 12 == 0 ? 12 : t.hour % 12).toString().padLeft(2,'0')}:${t.minute.toString().padLeft(2,'0')} ${t.hour >= 12 ? 'PM' : 'AM'}';

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: (peerAvatar != null && peerAvatar.isNotEmpty) ? NetworkImage(peerAvatar) : null,
                            child: (peerAvatar == null || peerAvatar.isEmpty) ? Icon(Icons.person) : null,
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text(peerName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
                              const SizedBox(width: 8),
                              Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                          subtitle: Text(lastContent, maxLines: 1, overflow: TextOverflow.ellipsis),
                          onTap: () {
                            if (peerId == null) return;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ConversationScreen(
                                  peerId: peerId,
                                  peerUsername: peerName,
                                  peerAvatarUrl: peerAvatar,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  }

                  return Center(child: Text('لا توجد بيانات'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
