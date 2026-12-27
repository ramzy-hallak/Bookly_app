import 'package:bookly_app/features/home/presentation/viewes/widget/newest_books_listview.dart';
import 'package:bookly_app/features/presentation/manger/newest_box.dart/newest_box_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NewestBooksListViewBlocBuilder extends StatelessWidget {
  const NewestBooksListViewBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBoxCubit, NewestBoxState>(
      builder: (context, state) {
        if (state is NewestBoxSuccess) {
          return NewestBooksListView(books: state.books);
        } else if (state is NewestBoxFailuers) {
          return Text(state.errMassage);
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
