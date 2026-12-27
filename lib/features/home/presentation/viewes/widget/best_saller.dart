import 'package:bookly_app/features/home/presentation/viewes/widget/book_item.dart';
import 'package:material_ui/material_ui.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 105,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: 1,
        itemBuilder: (context, index) {
          return const BookItem(image: 'assets/images/test_image.png');
        },
      ),
    );
  }
}
