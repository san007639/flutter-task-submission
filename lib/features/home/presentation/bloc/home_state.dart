import 'package:equatable/equatable.dart';

import '../../domain/entities/user_profile.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<UserProfile> profiles;

  const HomeLoaded({required this.profiles});

  @override
  List<Object?> get props => [profiles];
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}
