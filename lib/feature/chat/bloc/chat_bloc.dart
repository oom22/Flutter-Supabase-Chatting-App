import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SupabaseClient _supabase = Supabase.instance.client;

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
        print(privateChats);

        final groupMembers = await _supabase
            .from('group_members')
            .select('*, groups(*)')
            .eq('user_id', userId);

        final allChats = [...privateChats, ...groupMembers];
        emit(ChatLoaded(allChats));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });
  }
}
