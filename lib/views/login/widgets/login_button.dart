import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../config/components/round_button.dart';
import '../../../config/routes/routes_name.dart';
import '../../../data/response/enums.dart';
import '../../../utils/utils.dart';
import '../../../cubit/login/login_cubit.dart';

class LoginButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  const LoginButton({super.key, required this.formKey});


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
      previous.status != current.status,
      listener: (context, state) {
        if (state.status == PostApiStatus.completed) {
          Utils.flushBarSuccessMessage(state.message!, context);

          Future.delayed(const Duration(seconds: 1), () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RoutesName.homeScreen,
                  (route) => false,
            );
          });

          context.read<LoginCubit>().resetStatus();
        } else if (state.status == PostApiStatus.error) {
          Utils.flushBarErrorMessage(state.message!, context);
          context.read<LoginCubit>().resetStatus(); // reset after error too
        }
      },
      buildWhen: (previous, current) =>
      previous.status != current.status,
      builder: (context, state) {
        if (state.status == PostApiStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        return RoundButton(
          title: tr("Login"),
          onPress: () {
            if (formKey.currentState!.validate()) {
              context.read<LoginCubit>().login();
            } else {
              Utils.flushBarErrorMessage(
                tr("Please fill all fields correctly"),
                context,
              );
            }
          },
        );
      },
    );
  }
}

