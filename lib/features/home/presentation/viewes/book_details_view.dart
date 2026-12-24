import 'package:bookly_app/features/home/presentation/viewes/widget/book_details_view_body.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsView extends StatelessWidget {
  const BookDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: BookDetailsViewBody()),
    );
  }
}