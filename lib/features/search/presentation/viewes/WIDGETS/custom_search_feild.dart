import 'package:material_ui/material_ui.dart';



class CustomSearchFeildText extends StatelessWidget {
  const CustomSearchFeildText({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(

        hintText: "search",
        suffixIcon: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search),
        ),
      ),
    );
  }
}
