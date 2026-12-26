import 'package:bookly_app/features/search/presentation/viewes/WIDGETS/search_view_body.dart';
import 'package:material_ui/material_ui.dart';

class Searchview extends StatelessWidget {
  const Searchview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SafeArea(child: SearchViewBody())),
    );
  }
}
