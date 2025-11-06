import 'package:api_test/core/api/const/api_const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/remote/dio.dart';
import '../models/product_detail.dart';
import '../models/product_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  void getDate() {
    emit(GetHomeLoading());
    DioFinalHelper.getData(
      endPointName: PRODUCTS,
    ).then((value) {
      emit(GetHomeSuccess(ProductModel.fromJson(value.data)));
    }).catchError((e) {
      print(e.toString());
      emit(GetHomeError());
    });
  }

  void getDateDetail({
    required int id,
  }) {
    emit(GetHomeDetailsLoading());
    DioFinalHelper.getData(
      endPointName: PRODUCTSDETAILS(id),
    ).then((value) {
      emit(GetHomeDetailsSuccess(DataDetails.fromJson(value.data["data"])));
    }).catchError((e) {
      print(e.toString());
      emit(GetHomeErrorSuccess());
    });
  }
}
