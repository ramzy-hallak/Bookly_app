import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/presentation/manger/feauterd_box/feauterd_box_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'book_item.dart';

class FeaturesBookListView extends StatefulWidget {
  const FeaturesBookListView({super.key, this.books});
  final List<BookEntity>? books;

  @override
  State<FeaturesBookListView> createState() => _FeaturesBookListViewState();
}

class _FeaturesBookListViewState extends State<FeaturesBookListView> {
  final ScrollController scrollController = ScrollController();
  int nextPage = 1;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      var currentPosition = scrollController.position.pixels;
      var maxScrollLength = scrollController.position.maxScrollExtent;
      if (currentPosition >= 0.7 * maxScrollLength) {
        BlocProvider.of<FeauterdBoxCubit>(
          context,
        ).fetchFeaturedBooks(pageNumber: nextPage++);
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        controller: scrollController,
        itemCount: (widget.books?.length ?? 0) + 1,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == (widget.books?.length ?? 0)) {
            return const SizedBox(
              width: 100,
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return SizedBox(
            width: 100,
            child: BookItem(image: widget.books?[index].image ?? ''),
          );
        },
      ),
    );
  }
}
