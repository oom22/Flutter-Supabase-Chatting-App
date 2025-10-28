import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController userController = TextEditingController();
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) {});

    on<trySignIn>((event, emit) async {
      await Supabase.instance.client.auth.signUp(
        password: passwordController.text,
        email: emailController.text,
        data: {'username': userController.text},
      );
      emailController.clear();
      passwordController.clear();
      userController.clear();
      emit(SucsessSignin());
    });
  }
}
