import 'package:bookly_app/features/home/presentation/viewes/widget/action_bottom.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/book_item.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/custom_book_icon.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/rating_widget.dart';
import 'package:bookly_app/features/search/presentation/viewes/WIDGETS/Search_listview.dart';
import 'package:bookly_app/features/search/presentation/viewes/WIDGETS/custom_search_feild.dart';
import 'package:material_ui/material_ui.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const CustomSearchFeildText(),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: SearchResultItem(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CustomSearchListView extends StatelessWidget {
  const CustomSearchListView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            children: [
              const CustomBook(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 106),
                child: const BookItem(image: ''),
              ),
              Text(
                "The Jungle Book",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 6),
              Text(
                "Rudyard Kipling",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              const RatingWidget(mainAxisAlignment: MainAxisAlignment.center),
              const SizedBox(height: 48),
              const BoxAction(),
              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "You can also like",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              const SizedBox(height: 20),
              const SimlerBooklistView(),
            ],
          ),
        ),
      ],
    );
  }
}

class SimlerBooklistView extends StatelessWidget {
  const SimlerBooklistView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemExtent: 100,
        itemBuilder: (context, index) {
          return const BookItem(image: '');
        },
      ),
    );
  }
}
