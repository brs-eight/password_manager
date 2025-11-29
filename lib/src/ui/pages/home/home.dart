import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:password_manager/src/ui/pages/home/cubit/passwords_cubit.dart';
import 'package:password_manager/src/ui/widgets/my_text_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 300,
            child: BlocBuilder<PasswordsCubit, PasswordsState>(
              builder: (context, state) {
                if (state is PasswordsLoaded) {
                  return ListView.builder(
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(state.passwords[index].login ?? 'No login'),
                        subtitle: Text(
                          state.passwords[index].password ?? 'No password????',
                        ),
                        trailing: Text(
                          state.passwords[index].createdAt ?? 'createdat',
                        ),
                        leading: Text(state.passwords[index].id ?? 'No login'),
                      );
                    },
                    itemCount: state.passwords.length,
                  );
                }
                return Text('Other state');
              },
            ),
          ),
          MyTextButton(
            onTap: () {
              context.read<PasswordsCubit>().addPassword(
                login: 'rand',
                password: UniqueKey().toString(),
              );
            },
            buttonTextWidget: Text('Add pass random pass'),
          ),
          MyTextButton(
            onTap: () {
              context.read<PasswordsCubit>().getAllPasswords();
            },
            buttonTextWidget: Text('Add pass random pass'),
          ),
        ],
      ),
    );
  }
}
