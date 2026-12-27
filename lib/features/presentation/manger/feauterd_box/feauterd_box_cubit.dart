import 'package:bloc/bloc.dart';
import 'package:bookly_app/features/home/domin/entity/book_enyity.dart';
import 'package:bookly_app/features/home/domin/use_case/fetch_Feature_Books_use_case.dart';
import 'package:meta/meta.dart';

part 'feauterd_box_state.dart';

class FeauterdBoxCubit extends Cubit<FeauterdBoxState> {
  FeauterdBoxCubit(this.featuredBooksUseCase) : super(FeauterdBoxInitial());

  final fetchFeatureBooksusecase featuredBooksUseCase;
  List<BookEntity> allBooks = [];
  bool isLoadingMore = false;

  Future<void> fetchFeaturedBooks({int pageNumber = 0}) async {
    if (pageNumber == 0) {
      emit(FeauterdBoxLoading());
    } else {
      if (isLoadingMore) return;
      isLoadingMore = true;
      emit(FeauterdBoxPaginationLoading());
    }
    var result = await featuredBooksUseCase.call(pageNumber);
    isLoadingMore = false;
    result.fold(
      (failure) {
        if (pageNumber == 0) {
          emit(FeauterdBoxFailuers(errMassage: failure.errMessage));
        } else {
          emit(
            FeauterdBoxPaginationFailure(errMassage: failure.errMessage),
          );
        }
      },
      (books) {
        if (pageNumber == 0) {
          allBooks = books;
        } else {
          allBooks.addAll(books);
        }
        emit(FeauterdBoxFSuccess(books: List.of(allBooks)));
      },
    );
  }
}
