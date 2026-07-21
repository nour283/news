import '../../data/models/home_model.dart';

abstract class HomeState {}

class HomeInitState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final HomeModel homeModel;

  HomeSuccessState(this.homeModel);
}

class HomeErrorState extends HomeState {
  final String message;

  HomeErrorState(this.message);
}
