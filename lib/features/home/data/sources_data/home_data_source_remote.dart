import 'package:bookly_app/core/utils/api.dart';
import 'package:bookly_app/features/home/data/models/book_models/book_models.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';

abstract class HomeDataSourceRemote {
  Future<List<BookEntity>> fetchFeatureBooks();

  Future<List<BookEntity>> fetchnewesFeatureBooks();
}

class HomeDataSourceRemoteImpl extends HomeDataSourceRemote {
  final ApiService apiService;

  new({required this.apiService});
  @override
  Future<List<BookEntity>> fetchFeatureBooks() async {
    var data = await apiService.get(
      endpoint: 'volumes?filter=free-ebooks&q=programming',
    );
    List<BookEntity> books = [];
    for (var bookmap in data['items']) {
      books.add(BookModels.fromJson(bookmap));
    }
    return books;
  }

  @override
  Future<List<BookEntity>> fetchnewesFeatureBooks() {
    // TODO: implement fetchnewesFeatureBooks
    throw UnimplementedError();
  }
}
