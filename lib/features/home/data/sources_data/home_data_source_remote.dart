import 'package:bookly_app/core/utils/api.dart';
import 'package:bookly_app/features/home/data/models/book_models/book_models.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';

abstract class HomeDataSourceRemote {
  Future<List<BookEntity>> fetchFeatureBooks({int pageNumber = 0});

  Future<List<BookEntity>> fetchnewesFeatureBooks();
}

class HomeDataSourceRemoteImpl extends HomeDataSourceRemote {
  final ApiService apiService;

  HomeDataSourceRemoteImpl({required this.apiService});

  @override
  Future<List<BookEntity>> fetchFeatureBooks({int pageNumber = 0}) async {
    var data = await apiService.get(
      endpoint:
          'volumes?Filtering=free-ebooks&q=programming&startIndex=${pageNumber * 10}',
    );
    List<BookEntity> books = getBooksList(data);
    return books;
  }

  @override
  Future<List<BookEntity>> fetchnewesFeatureBooks() async {
    var data = await apiService.get(
      endpoint: 'volumes?Filtering=free-ebooks&Sorting=newest&q=programming',
    );
    List<BookEntity> books = getBooksList(data);
    return books;
  }

  List<BookEntity> getBooksList(Map<String, dynamic> data) {
    List<BookEntity> books = [];
    for (var bookMap in data['items']) {
      books.add(BookModels.fromJson(bookMap));
    }
    return books;
  }
}