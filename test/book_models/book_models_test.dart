import 'package:bookly_app/features/home/data/models/book_models/book_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromJson maps title, author and image', () {
    final book = BookModels.fromJson({
      'id': 'abc',
      'volumeInfo': {
        'title': 'Clean Code',
        'authors': ['Robert Martin'],
        'imageLinks': {'thumbnail': 'https://example.com/cover.jpg'},
      },
    });

    expect(book.bookid, 'abc');
    expect(book.title, 'Clean Code');
    expect(book.authorname, 'Robert Martin');
    expect(book.image, 'https://example.com/cover.jpg');
  });

  test('fromJson tolerates missing volumeInfo', () {
    final book = BookModels.fromJson({'id': 'abc'});

    expect(book.bookid, 'abc');
    expect(book.title, '');
    expect(book.authorname, '');
    expect(book.image, '');
  });
}
