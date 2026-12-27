part of 'feauterd_box_cubit.dart';

@immutable
sealed class FeauterdBoxState {}

final class FeauterdBoxInitial extends FeauterdBoxState {}

final class FeauterdBoxLoading extends FeauterdBoxState {}

final class FeauterdBoxFailuers extends FeauterdBoxState {
  final String errMassage;

  FeauterdBoxFailuers({required this.errMassage});
}

final class FeauterdBoxFSuccess extends FeauterdBoxState {
  final List<BookEntity> books;

  FeauterdBoxFSuccess({required this.books});
}

final class FeauterdBoxPaginationLoading extends FeauterdBoxState {}

final class FeauterdBoxPaginationFailure extends FeauterdBoxState {
  final String errMassage;

  FeauterdBoxPaginationFailure({required this.errMassage});
}
