import 'package:dartz/dartz.dart';

import '../../../../core/network/api_helper.dart';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/error_model.dart';
import '../models/home_model.dart';

class HomeRepo {
  Future<Either<ErrorModel, HomeModel>> getFeatured() async {
    try {
      final json = await ApiHelper.instance.get(
        endpoint: EndPoints.topHeadlines,
        queryParams: {'country': 'us', 'category': 'general', 'pageSize': '3'},
      );

      return Right(HomeModel.fromJson(json));
    } on ErrorModel catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        ErrorModel(status: 'error', code: 'unknown', message: e.toString()),
      );
    }
  }

  Future<Either<ErrorModel, HomeModel>> getTopHeadlines() async {
    try {
      final json = await ApiHelper.instance.get(
        endpoint: EndPoints.topHeadlines,
        queryParams: {
          'country': 'us',
          'category': 'technology',
          'pageSize': '3',
        },
      );

      return Right(HomeModel.fromJson(json));
    } on ErrorModel catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        ErrorModel(status: 'error', code: 'unknown', message: e.toString()),
      );
    }
  }
}
