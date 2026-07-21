
abstract class ExplorState {}

class ExplorInitState extends ExplorState {}

class ExploroadingState extends ExplorState {}

class ExplorSuccessState extends ExplorState {
  final HomeModel homeModel;

  ExplorSuccessState(this.homeModel);
}

class HomeErrorState extends ExplorState {
  final String message;

  HomeErrorState(this.message);
}
