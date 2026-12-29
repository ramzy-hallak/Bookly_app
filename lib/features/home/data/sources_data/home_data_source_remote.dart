import 'dart:developer';

import 'package:bookly_app/core/utils/api.dart';
import 'package:bookly_app/features/home/data/models/book_models/book_models.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:hive_flutter/hive_flutter.dart';

const String _booksApiKey = String.fromEnvironment('BOOKS_API_KEY');
const String _keyParam = _booksApiKey.isEmpty ? '' : '&key=$_booksApiKey';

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
          'volumes?Filtering=free-ebooks&q=programming&startIndex=${pageNumber * 10}$_keyParam',
    );
    log("_____________________ $data");
    List<BookEntity> books = getBooksList(data);
    saveBooksData(books, 'featured_box');
    return books;
  }

  @override
  Future<List<BookEntity>> fetchnewesFeatureBooks() async {
    var data = await apiService.get(
      endpoint: 'volumes?Filtering=free-ebooks&Sorting=newest&q=programming$_keyParam',
    );
    log("_____________________ $data");
    List<BookEntity> books = getBooksList(data);
    saveBooksData(books, 'newest_box');
    return books;
  }

  List<BookEntity> getBooksList(Map<String, dynamic> data) {
    List<BookEntity> books = [];
    for (var bookMap in data['items']) {
      books.add(BookModels.fromJson(bookMap));
    }
    return books;
  }

  void saveBooksData(List<BookEntity> books, String boxName) {
    var box = Hive.box<BookEntity>(boxName);
    box.addAll(books);
  }
}
