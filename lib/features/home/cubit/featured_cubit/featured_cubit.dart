import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/home_model.dart';
import '../../data/repo/home_repo.dart';
import 'featured_state.dart';

class FeaturedCubit extends Cubit<FeaturedState> {
  FeaturedCubit() : super(FeaturedInitState());

  static FeaturedCubit get(context) => BlocProvider.of(context);

  HomeRepo repo = HomeRepo();

  List<ArticleModel> articles = [];
  int currentPage = 0;

  void getFeatured() async {
    emit(FeaturedLoadingState());

    final result = await repo.getFeatured();

    result.fold((errorModel) => emit(FeaturedErrorState(errorModel.message)), (
      homeModel,
    ) {
      articles = homeModel.articles;
      emit(FeaturedSuccessState(homeModel));
    });
  }

  void onPageChanged(int index) {
    currentPage = index;
    emit(FeaturedPageChangedState(currentPage));
  }
}
