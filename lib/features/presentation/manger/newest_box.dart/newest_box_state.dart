part of 'newest_box_cubit.dart';

@immutable
sealed class NewestBoxState {}

final class NewestBoxInitial extends NewestBoxState {}

final class NewestBoxLoading extends NewestBoxState {}

final class NewestBoxFailuers extends NewestBoxState {
  final String errMassage;

  NewestBoxFailuers({required this.errMassage});
}

final class NewestBoxSuccess extends NewestBoxState {
  final List<BookEntity> books;

  NewestBoxSuccess({required this.books});
}
