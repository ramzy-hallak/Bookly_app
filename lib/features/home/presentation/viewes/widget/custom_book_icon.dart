




import 'package:material_ui/material_ui.dart';

class CustomBook extends StatelessWidget {
  const CustomBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.close)),

        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shopping_cart_sharp),
        ),
      ],
    );
  }
}