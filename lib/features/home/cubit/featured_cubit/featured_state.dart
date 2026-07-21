import '../../data/models/home_model.dart';

abstract class FeaturedState {}

class FeaturedInitState extends FeaturedState {}

class FeaturedLoadingState extends FeaturedState {}

class FeaturedSuccessState extends FeaturedState {
  final HomeModel homeModel;

  FeaturedSuccessState(this.homeModel);
}

class FeaturedPageChangedState extends FeaturedState {
  final int currentPage;

  FeaturedPageChangedState(this.currentPage);
}

class FeaturedErrorState extends FeaturedState {
  final String message;

  FeaturedErrorState(this.message);
}
