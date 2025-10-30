import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../utils/validations.dart';
import '../../../cubit/login/login_cubit.dart';
import 'custom_text_form_field.dart';

class EmailField extends StatelessWidget {
  final FocusNode emailFocusNode;

  const EmailField({super.key, required this.emailFocusNode});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) => previous.email != current.email,
      builder: (context, state) {
        return CustomTextFormField(
          hintText: tr("Email"),
          keyboardType: TextInputType.emailAddress,
          validator: (value) => Validations.validateEmail(value ?? ''),
          prefixIcon: Icons.email,
          onChanged: (value) {
            context.read<LoginCubit>().updateEmail(value);
          },
          focusNode: emailFocusNode,
          textInputAction: TextInputAction.next,
        );
      },
    );
  }
}
