import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:async';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SupabaseClient _supabase = Supabase.instance.client;
  StreamSubscription<List<Map<String, dynamic>>>? _messagesSubscription;

  ChatBloc() : super(ChatInitial()) {
    on<LoadChatsEvent>((event, emit) async {
      emit(ChatLoading());
      try {
        final userId = _supabase.auth.currentUser?.id;

        if (userId == null) {
          emit(ChatLoaded([]));
          return;
        }

        final privateChats = await _supabase
            .from('messages')
            .select('*, sender_id:sender_id(*), receiver_id:receiver_id(*)')
            .or('sender_id.eq.$userId,receiver_id.eq.$userId')
            .order('created_at');

        final byPeer = <String, Map<String, dynamic>>{};
        for (final m in privateChats) {
          final s = m['sender_id'], r = m['receiver_id'];
          final iAmSender = s['id'] == userId;
          final peer = iAmSender ? r : s;
          final pid = peer['id'].toString();

          byPeer.putIfAbsent(
            pid,
            () => {
              'peerId': pid,
              'peerUsername': peer['username'] ?? 'بدون اسم',
              'peerAvatarUrl': peer['avatar_url'],
              'lastContent': m['content'] ?? '',
              'lastCreatedAt': m['created_at'],
            },
          );
        }
        final conversations = byPeer.values.toList();

        // Keep groupMembers fetch if needed elsewhere
        // final groupMembers = await _supabase
        //     .from('group_members')
        //     .select('*, groups(*)')
        //     .eq('user_id', userId);

        emit(ChatLoaded(conversations));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });

    _messagesSubscription = _supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .listen((_) {
      add(LoadChatsEvent());
    });
  }


}
