import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failuers, List<BookEntity>>> fetchFeatureBooks({
    int pageNumber = 0,
  });

  Future<Either<Failuers, List<BookEntity>>> fetchnewesFeatureBooks();
}
