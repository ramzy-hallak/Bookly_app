import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart'
    show BookEntity;
import 'package:bookly_app/features/home/domin/repo/home_repo.dart';
import 'package:dartz/dartz.dart';

// ignore: camel_case_types
class fetchFeatureBooksusecase {
  final HomeRepo homeRepo;

  fetchFeatureBooksusecase(this.homeRepo);

  Future<Either<Failuers, List<BookEntity>>> call(int pageNumber) {
    return homeRepo.fetchFeatureBooks(pageNumber: pageNumber);
  }
}

abstract class usecase<type> {
  Future<Either<Failuers, type>> call();
}
