import 'package:bookly_app/features/home/data/repos/home_repos_impl.dart';
import 'package:bookly_app/features/home/data/sources_data/home_data_local_source.dart';
import 'package:bookly_app/features/home/data/sources_data/home_data_source_remote.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeRemote extends HomeDataSourceRemote {
  FakeRemote({this.books, this.error});

  final List<BookEntity>? books;
  final Object? error;

  @override
  Future<List<BookEntity>> fetchFeatureBooks({int pageNumber = 0}) async {
    if (error != null) throw error!;
    return books ?? [];
  }

  @override
  Future<List<BookEntity>> fetchnewesFeatureBooks() async {
    if (error != null) throw error!;
    return books ?? [];
  }
}

class FakeLocal extends HomeDataSourceLocal {
  FakeLocal(this.books);

  final List<BookEntity> books;

  @override
  List<BookEntity> fetchFeatureBooks({int pageNumber = 0}) => books;

  @override
  List<BookEntity> fetchnewesFeatureBooks() => books;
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

  test('returns Right with local books when cache is not empty', () async {
    final repo = HomeReposImpl(
      homeDataSourceRemote: FakeRemote(error: Exception('should not be called')),
      homeDataSourceLocal: FakeLocal(books),
    );

    final result = await repo.fetchFeatureBooks();

    expect(result.isRight(), isTrue);
    expect(result.getOrElse(() => []), books);
  });

  test('returns Right with remote books when cache is empty', () async {
    final repo = HomeReposImpl(
      homeDataSourceRemote: FakeRemote(books: books),
      homeDataSourceLocal: FakeLocal([]),
    );

    final result = await repo.fetchFeatureBooks();

    expect(result.isRight(), isTrue);
    expect(result.getOrElse(() => []), books);
  });

  test('returns Left with failure when remote throws', () async {
    final repo = HomeReposImpl(
      homeDataSourceRemote: FakeRemote(error: Exception('boom')),
      homeDataSourceLocal: FakeLocal([]),
    );

    final result = await repo.fetchFeatureBooks();

    expect(result.isLeft(), isTrue);
    result.fold(
      (failure) => expect(failure.errMessage, contains('boom')),
      (_) => fail('expected Left'),
    );
  });
}
