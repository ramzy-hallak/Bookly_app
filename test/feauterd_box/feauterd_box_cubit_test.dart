import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/repo/home_repo.dart';
import 'package:bookly_app/features/home/domin/use_case/fetch_Feature_Books_use_case.dart';
import 'package:bookly_app/features/presentation/manger/feauterd_box/feauterd_box_cubit.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeHomeRepo extends HomeRepo {
  FakeHomeRepo(this.result, {this.pageResults});

  final Either<Failuers, List<BookEntity>> result;
  final Map<int, Either<Failuers, List<BookEntity>>>? pageResults;

  @override
  Future<Either<Failuers, List<BookEntity>>> fetchFeatureBooks({
    int pageNumber = 0,
  }) async => pageResults?[pageNumber] ?? result;

  @override
  Future<Either<Failuers, List<BookEntity>>> fetchnewesFeatureBooks() async =>
      result;
}

void main() {
  final books = [
    BookEntity(
      bookid: '1',
      image: null,
      title: 'Test Book',
      authorname: 'Author',
      price: 10,
      rating: 4.5,
    ),
  ];

  test('emits [Loading, Success] when fetch succeeds', () async {
    final cubit = FeauterdBoxCubit(
      fetchFeatureBooksusecase(FakeHomeRepo(Right(books))),
    );
    final states = <FeauterdBoxState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.fetchFeaturedBooks();
    await Future<void>.delayed(Duration.zero);

    expect(states, hasLength(2));
    expect(states[0], isA<FeauterdBoxLoading>());
    expect(states[1], isA<FeauterdBoxFSuccess>());
    expect((states[1] as FeauterdBoxFSuccess).books, books);

    await sub.cancel();
    await cubit.close();
  });

  test('emits [Loading, Failuers] when fetch fails', () async {
    final cubit = FeauterdBoxCubit(
      fetchFeatureBooksusecase(
        FakeHomeRepo(Left(ServerFailure('No internet connection'))),
      ),
    );
    final states = <FeauterdBoxState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.fetchFeaturedBooks();
    await Future<void>.delayed(Duration.zero);

    expect(states, hasLength(2));
    expect(states[0], isA<FeauterdBoxLoading>());
    expect(states[1], isA<FeauterdBoxFailuers>());
    expect(
      (states[1] as FeauterdBoxFailuers).errMassage,
      'No internet connection',
    );

    await sub.cancel();
    await cubit.close();
  });

  test('pagination appends page 1 books to page 0', () async {
    final page1 = [
      BookEntity(
        bookid: '2',
        image: null,
        title: 'Second Book',
        authorname: 'Author',
        price: 12,
        rating: 4.0,
      ),
    ];
    final cubit = FeauterdBoxCubit(
      fetchFeatureBooksusecase(
        FakeHomeRepo(
          Right(books),
          pageResults: {0: Right(books), 1: Right(page1)},
        ),
      ),
    );
    final states = <FeauterdBoxState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.fetchFeaturedBooks(pageNumber: 0);
    await cubit.fetchFeaturedBooks(pageNumber: 1);
    await Future<void>.delayed(Duration.zero);

    final last = states.last as FeauterdBoxFSuccess;
    expect(last.books, hasLength(2));
    expect(last.books.first.title, 'Test Book');
    expect(last.books.last.title, 'Second Book');

    await sub.cancel();
    await cubit.close();
  });
}
