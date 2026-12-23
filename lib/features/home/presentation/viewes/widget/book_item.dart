import 'package:bookly_app/core/utils/assets.dart';
import 'package:material_ui/material_ui.dart';

class BookItem extends StatelessWidget {
  const BookItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: 100,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 231, 30, 30),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Image.asset(
        AssetsData.book1,
        width: 100,
        height: 150,
        fit: BoxFit.fill,
      ),
    );
  }
}
