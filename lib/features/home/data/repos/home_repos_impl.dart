import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/data/sources_data/home_data_local_source.dart';
import 'package:bookly_app/features/home/data/sources_data/home_data_source_remote.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeReposImpl extends HomeRepo {
  final HomeDataSourceRemote homeDataSourceRemote;
  final HomeDataSourceLocal homeDataSourceLocal;

  HomeReposImpl({
    required this.homeDataSourceRemote,
    required this.homeDataSourceLocal,
  });

  @override
  Future<Either<Failuers, List<BookEntity>>> fetchFeatureBooks({
    int pageNumber = 0,
  }) async {
    List<BookEntity> booksList;
    try {
      booksList = homeDataSourceLocal.fetchFeatureBooks(
        pageNumber: pageNumber,
      );
      if (booksList.isNotEmpty) {
        return right(booksList);
      }
      booksList = await homeDataSourceRemote.fetchFeatureBooks(
        pageNumber: pageNumber,
      );
      return right(booksList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failuers, List<BookEntity>>> fetchnewesFeatureBooks() async {
    try {
      List<BookEntity> books;
      books = homeDataSourceLocal.fetchnewesFeatureBooks();
      if (books.isNotEmpty) {
        return right(books);
      }
      books = await homeDataSourceRemote.fetchnewesFeatureBooks();
      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
