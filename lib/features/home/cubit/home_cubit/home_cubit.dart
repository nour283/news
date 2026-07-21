import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitState());

  static HomeCubit get(context) => BlocProvider.of(context);

  HomeRepo repo = HomeRepo();

  void getTopHeadlines() async {
    emit(HomeLoadingState());

    final result = await repo.getTopHeadlines();

    result.fold(
      (errorModel) => emit(HomeErrorState(errorModel.message)),
      (homeModel) => emit(HomeSuccessState(homeModel)),
    );
  }
}
