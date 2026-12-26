import 'package:bookly_app/core/utils/styles.dart';
import 'package:material_ui/material_ui.dart';

class RatingWidget extends StatelessWidget {
  const RatingWidget({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });
  // ignore: strict_top_level_inference, prefer_typing_uninitialized_variables
  final mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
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
