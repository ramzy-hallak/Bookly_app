
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:hive_flutter/adapters.dart';

abstract class HomeDataSourceLocal {
  List<BookEntity> fetchFeatureBooks({int pageNumber = 0});

  List<BookEntity> fetchnewesFeatureBooks();
   
}
class HomeDataLocalSourceImpl extends HomeDataSourceLocal {
  @override
  List<BookEntity> fetchFeatureBooks({int pageNumber = 0}) {
    var box= Hive.box<BookEntity>('featured_box');
   return box.values.toList();
  }

  @override
  List<BookEntity> fetchnewesFeatureBooks() {
   var box= Hive.box<BookEntity>('newest_box');
   return box.values.toList();
  }
  
} 