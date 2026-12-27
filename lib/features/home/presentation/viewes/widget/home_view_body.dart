import 'package:bookly_app/features/home/presentation/viewes/widget/custom_appbar.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/featuers_listview_blocbuldier.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/newest_books_listview_bloc_builder.dart';
import 'package:bookly_app/core/utils/styles.dart';
import 'package:material_ui/material_ui.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomAppBar(),
            const FeaturesBookListViewBlocBuldier(),
            const SizedBox(height: 40),
            const Text("Best Seller", style: Styles18.titleMedium),
            const SizedBox(height: 20),
            const NewestBooksListViewBlocBuilder(),
          ],
        ),
      ),
    );
  }
}
