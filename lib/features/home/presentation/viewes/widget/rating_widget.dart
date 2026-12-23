import 'package:bookly_app/core/utils/styles.dart';
import 'package:material_ui/material_ui.dart';

class RatingWidget extends StatelessWidget {
  const RatingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 18),
        const SizedBox(width: 4),
        Text("4.8", style: Styles18.titleMedium),
        const SizedBox(width: 4),
        Text(
          "(2390)",
          style: Styles18.titleMedium.copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
