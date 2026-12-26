
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';

abstract class HomeDataSourceRemote {

 Future<List<BookEntity>> fetchFeatureBooks();

  Future<List<BookEntity>> fetchnewesFeatureBooks();


}


class HomeDataSourceRemoteImpl extends HomeDataSourceRemote{
  @override
  Future<List<BookEntity>> fetchFeatureBooks() {
    // TODO: implement fetchFeatureBooks
    throw UnimplementedError();
  }

  @override
  Future<List<BookEntity>> fetchnewesFeatureBooks() {
    // TODO: implement fetchnewesFeatureBooks
    throw UnimplementedError();
  }




}