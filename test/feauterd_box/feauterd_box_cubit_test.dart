import 'package:bookly_app/core/erroes/failuers.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/repo/home_repo.dart';
import 'package:bookly_app/features/home/domin/use_case/fetch_Feature_Books_use_case.dart';
import 'package:bookly_app/features/presentation/manger/feauterd_box/feauterd_box_cubit.dart';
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
}
