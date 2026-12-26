
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';

abstract class HomeDataSourceLocal {
  List<BookEntity> fetchFeatureBooks({int pageNumber = 0});

  List<BookEntity> fetchnewesFeatureBooks();
   
}
class HomeDataLocalSourceImpl extends HomeDataSourceLocal {
  @override
  List<BookEntity> fetchFeatureBooks({int pageNumber = 0}) {
    // TODO: implement fetchFeatureBooks
    throw UnimplementedError();
  }

  @override
  List<BookEntity> fetchnewesFeatureBooks() {
    // TODO: implement fetchnewesFeatureBooks
    throw UnimplementedError();
  }
  
} 