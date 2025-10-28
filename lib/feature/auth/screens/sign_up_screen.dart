import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sao/feature/auth/bloc/auth_bloc.dart';

class SignUpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),

      child: Builder(
        builder: (context) {
          final bloc = context.read<AuthBloc>();

          return Scaffold(
            body: Center(
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  if (state is SucsessSignin) {
                    return Text("done");
                  }
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(controller: bloc.emailController),
                      TextField(controller: bloc.userController),
                      TextField(controller: bloc.passwordController),
                      ElevatedButton(
                        onPressed: () async {
                          try {
                            bloc.add(trySignIn());
                          } catch (e) {
                            print(e);
                          }
                        },
                        child: Text('Sign Up'),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
