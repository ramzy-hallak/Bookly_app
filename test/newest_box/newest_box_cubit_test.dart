import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/repo/home_repo.dart';
import 'package:bookly_app/features/home/domin/use_case/fetch_newest_books_use_case.dart';
import 'package:bookly_app/features/presentation/manger/newest_box.dart/newest_box_cubit.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeHomeRepo extends HomeRepo {
  FakeHomeRepo(this.result);

  final Either<Failuers, List<BookEntity>> result;

  @override
  Future<Either<Failuers, List<BookEntity>>> fetchFeatureBooks({
    int pageNumber = 0,
  }) async => result;

  @override
  Future<Either<Failuers, List<BookEntity>>> fetchnewesFeatureBooks() async =>
      result;
}

void main() {
  final books = [
    BookEntity(
      bookid: '1',
      image: null,
      title: 'New Book',
      authorname: 'Author',
      price: 10,
      rating: 4.5,
    ),
  ];

  test('emits [Loading, Success] when fetch succeeds', () async {
    final cubit = NewestBoxCubit(
      FetchNewestBooksUseCase(FakeHomeRepo(Right(books))),
    );
    final states = <NewestBoxState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.fetchNewestBooks();
    await Future<void>.delayed(Duration.zero);

    expect(states, hasLength(2));
    expect(states[0], isA<NewestBoxLoading>());
    expect(states[1], isA<NewestBoxSuccess>());
    expect((states[1] as NewestBoxSuccess).books, books);

    await sub.cancel();
    await cubit.close();
  });

  test('emits [Loading, Failuers] when fetch fails', () async {
    final cubit = NewestBoxCubit(
      FetchNewestBooksUseCase(
        FakeHomeRepo(Left(ServerFailure('No internet connection'))),
      ),
    );
    final states = <NewestBoxState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.fetchNewestBooks();
    await Future<void>.delayed(Duration.zero);

    expect(states, hasLength(2));
    expect(states[0], isA<NewestBoxLoading>());
    expect(states[1], isA<NewestBoxFailuers>());
    expect(
      (states[1] as NewestBoxFailuers).errMassage,
      'No internet connection',
    );

    await sub.cancel();
    await cubit.close();
  });
}
