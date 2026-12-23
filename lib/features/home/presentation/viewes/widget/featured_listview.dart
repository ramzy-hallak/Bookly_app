
import 'package:material_ui/material_ui.dart';

import 'book_item.dart';
class FeaturesBookListView extends StatelessWidget {
  const FeaturesBookListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      
      height: 150,

      child: ListView.builder(
        itemCount: 10,
       
        scrollDirection: Axis.horizontal,
        itemExtent: 100,
        
        itemBuilder: (context, index) {
          return BookItem();
        },
      ),
    );
  }
}
