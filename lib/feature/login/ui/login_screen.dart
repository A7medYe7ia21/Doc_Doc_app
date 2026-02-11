import 'package:docdoc/core/helpers/spacing.dart';
import 'package:docdoc/core/theming/style.dart';
import 'package:docdoc/core/widgets/app_text_button.dart';
import 'package:docdoc/core/widgets/app_text_form_field.dart';
import 'package:docdoc/feature/login/data/models/login_request_body.dart';
import 'package:docdoc/feature/login/logic/cubit/login_cubit.dart';
import 'package:docdoc/feature/login/widgets/alreay_account_text.dart';
import 'package:docdoc/feature/login/widgets/email_and_password.dart';
import 'package:docdoc/feature/login/widgets/login_bloc_listener.dart';
import 'package:docdoc/feature/login/widgets/terms_and_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome back", style: TextStyles.font24BlueBold),
                verticalSpacing(8),
                Text(
                  "We're excited to have you back, can't wait to see what you've been up to since you last logged in",
                  style: TextStyles.font14grayregular,
                ),
                verticalSpacing(36),

                Column(
                  children: [
                    const EmailAndPassword(),
                    verticalSpacing(24),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        "Forgot Password ?",
                        style: TextStyles.font13gBlueregular,
                      ),
                    ),
                    verticalSpacing(40),
                    AppTextButton(
                      buttonText: "Login",
                      textStyle: TextStyles.font16ehiteSemibold,
                      onpressed: () {
                        validateThenDoLogin(context);
                      },
                    ),
                    verticalSpacing(16),
                    TermsAndConditionText(),
                    verticalSpacing(16),
                    AlreadyHaveAccountText(),
                    const LoginBlocListener(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenDoLogin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLoadingState(
        LoginRequestBody(
          email: context.read<LoginCubit>().emailController.text,
          password: context.read<LoginCubit>().passwordController.text,
        ),
      );
    }
  }
}
