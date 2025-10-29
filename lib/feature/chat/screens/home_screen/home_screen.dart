import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sao/feature/chat/bloc/chat_bloc.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/chat_tile.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/helper_functions.dart';
import 'package:sao/feature/chat/screens/private_chat_screen.dart';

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
        appBar: buildAppBar(),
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
                        return ListTile(
                          leading: CircleAvatar(child: Icon(Icons.person)),
                          title: Text(
                            'محادثة ${state.chats[index]["peerUsername"]}',
                          ),
                          subtitle: Text(state.chats[index]["lastContent"]),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (BuildContext context) =>
                                    PrivateChatScreen(
                                      peerId: state.chats[index]["peerId"],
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
