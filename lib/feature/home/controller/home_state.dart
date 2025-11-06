import '../models/product_detail.dart';
import '../models/product_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class GetHomeLoading extends HomeState {}

class GetHomeSuccess extends HomeState {
  final ProductModel model;
  GetHomeSuccess(this.model);
}

class GetHomeError extends HomeState {}


class GetHomeDetailsLoading extends HomeState {}

class GetHomeDetailsSuccess extends HomeState {
  final DataDetails model;
  GetHomeDetailsSuccess(this.model);
}

class GetHomeErrorSuccess extends HomeState {}
