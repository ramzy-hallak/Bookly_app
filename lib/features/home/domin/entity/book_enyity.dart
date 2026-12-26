class BookEntity {
  final String bookid;
  final String? image;
  final String title;
  final String authorname;
  final num? price;
  final num? rating;

  new({
    required this.image,
    required this.title,
    required this.authorname,
    required this.price,
    required this.rating,
    required this.bookid,
  });
}
