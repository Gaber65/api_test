import 'package:api_test/core/api/const/api_const.dart';
import 'package:api_test/core/api/remote/dio.dart';
import 'package:api_test/feature/auth/models/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  static AuthCubit get(context) => BlocProvider.of(context);

  Future getLogin({
    required String email,
    required String pass,
    required String phone,
    required String name,
  }) async {
    emit(LoginLoading());
    DioFinalHelper.postData(
      endPointName: REGISTER,
      data: {
        "email": email,
        "password": pass,
        "phone": phone,
        "name": name,
      },
    ).then((value) {
      emit(LoginSuccess(AuthLogin.fromJson(value.data)));
    }).catchError((e){
      print(e.toString());
      emit(LoginError(e.toString()));
    });
  }
}
