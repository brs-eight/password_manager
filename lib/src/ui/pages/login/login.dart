import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:password_manager/src/data/repository/password_repository.dart';
import 'package:password_manager/src/ui/pages/login/cubit/login_cubit.dart';
import 'package:password_manager/src/ui/widgets/my_text_button.dart';
import 'package:password_manager/src/ui/widgets/my_text_field.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = GetIt.I.get<PasswordRepository>();

    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: repo.getLoginPassword(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const CircularProgressIndicator();
            }

            final hasPassword = snapshot.data != null;

            if (!hasPassword) {
              // Show registration/setup UI
              final passController = TextEditingController();
              final confirmController = TextEditingController();

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('assets/images/app_icon_asset.jpg'),
                    TextField(
                      controller: passController,
                      decoration: const InputDecoration(hintText: 'New password'),
                      obscureText: true,
                    ),
                    TextField(
                      controller: confirmController,
                      decoration:
                          const InputDecoration(hintText: 'Confirm password'),
                      obscureText: true,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () async {
                        final p = passController.text;
                        final c = confirmController.text;
                        if (p.isEmpty || p != c) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Passwords do not match')));
                          return;
                        }
                        await repo.setLoginPassword(p);
                        if (!context.mounted) return;
                        context.go('/home');
                      },
                      child: const Text('Set password'),
                    ),
                  ],
                ),
              );
            }

            // Normal login UI
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/app_icon_asset.jpg'),
                BlocListener<LoginCubit, LoginState>(
                  listener: (context, state) {
                    if (state is LoginSuccess) {
                      final talker = GetIt.I.get<Talker>();
                      talker.debug(state.passwordModel);
                      talker.debug(state.profileModel);
                      // Navigate to home when login succeeds
                      if (!context.mounted) return;
                      context.go('/home');
                    } else if (state is LoginFailed) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorText ?? 'Unexpected error'),
                        ),
                      );
                    }
                  },
                  child: MyTextField(
                    hintText: 'Password',
                    onSubmitted: (p0) {
                      context.read<LoginCubit>().checkPassword(password: p0 ?? '');
                    },
                  ),
                ),
                MyTextButton(
                  onTap: () {
                    
                  },
                  buttonTextWidget: const Text('forgot password?'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
