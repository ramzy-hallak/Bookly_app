import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/repo/home_repo.dart';
import 'package:dartz/dartz.dart';

class FetchNewestBooksUseCase {
  final HomeRepo homeRepo;

  FetchNewestBooksUseCase(this.homeRepo);

  Future<Either<Failuers, List<BookEntity>>> call() {
    return homeRepo.fetchnewesFeatureBooks();
  }
}
