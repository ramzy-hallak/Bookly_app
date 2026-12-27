import 'package:bookly_app/features/home/presentation/viewes/widget/custom_book_image_loading_indicator.dart';
import 'package:bookly_app/features/home/presentation/viewes/widget/featured_listview.dart';
import 'package:bookly_app/features/presentation/manger/feauterd_box/feauterd_box_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FeaturesBookListViewBlocBuldier extends StatelessWidget {
  const FeaturesBookListViewBlocBuldier({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeauterdBoxCubit, FeauterdBoxState>(
      builder: (context, state) {
        if (state is FeauterdBoxFSuccess) {
          return FeaturesBookListView(books: state.books);
        } else if (state is FeauterdBoxFailuers) {
          return Text(state.errMassage);
        } else if (state is FeauterdBoxPaginationLoading) {
          return FeaturesBookListView(
            books: BlocProvider.of<FeauterdBoxCubit>(context).allBooks,
          );
        } else {
          return SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return const CustomBookImageLoadingIndicator();
              },
            ),
          );
        }
      },
    );
  }
}
