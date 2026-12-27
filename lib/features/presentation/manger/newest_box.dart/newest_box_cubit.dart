import 'package:bloc/bloc.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/use_case/fetch_newest_books_use_case.dart';
import 'package:meta/meta.dart';

part 'newest_box_state.dart';

class NewestBoxCubit extends Cubit<NewestBoxState> {
  NewestBoxCubit(this.fetchNewestBooksUseCase) : super(NewestBoxInitial());

  final FetchNewestBooksUseCase fetchNewestBooksUseCase;

  Future<void> fetchNewestBooks() async {
    emit(NewestBoxLoading());
    var result = await fetchNewestBooksUseCase.call();
    result.fold(
      (failure) {
        emit(NewestBoxFailuers(errMassage: failure.errMessage));
      },
      (books) {
        emit(NewestBoxSuccess(books: books));
      },
    );
  }
}
