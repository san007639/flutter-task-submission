import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeRequested extends HomeEvent {}

class HomeRefreshed extends HomeEvent {}

class HomeCardSwiped extends HomeEvent {
  final bool liked;

  const HomeCardSwiped({required this.liked});

  @override
  List<Object?> get props => [liked];
}
