import 'package:bookly_app/features/home/presentation/viewes/widget/best_saller.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/custom_appbar.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/featured_listview.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/rating_widget.dart';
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
            const FeaturesBookListView(),
            const SizedBox(height: 40),
            const Text("Best Seller", style: Styles18.titleMedium),
            const SizedBox(height: 20),
            for (int i = 0; i < 10; i++) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BestSellerListView(),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Harry Potter and the Goblet of Fire",
                          style: Style20.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        const RatingWidget(),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}
