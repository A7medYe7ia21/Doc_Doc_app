import 'package:docdoc/core/networking/api_result.dart';
import 'package:docdoc/feature/login/data/models/login_request_body.dart';
import 'package:docdoc/feature/login/data/repos/login_repo.dart';
import 'package:docdoc/feature/login/logic/cubit/login_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo;
  LoginCubit(this.loginRepo) : super(const LoginState.initial());

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitLoadingState(LoginRequestBody loginRequestBody) async {
    emit(const LoginState.loading());
    final response = await loginRepo.login(loginRequestBody);
    response.when(
      success: (loginResponse) {
        emit(LoginState.success(loginResponse));
      },
      failure: (error) {
        emit(LoginState.error(error: error.apiErrorModel.message ?? ' '));
      },
    );
  }
}
