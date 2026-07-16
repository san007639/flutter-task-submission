import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/fetch_home_users_usecase.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final FetchHomeUsersUseCase fetchHomeUsersUseCase;

  HomeBloc({required this.fetchHomeUsersUseCase}) : super(HomeLoading()) {
    on<HomeRequested>(_onRequested);
    on<HomeRefreshed>(_onRequested);
    on<HomeCardSwiped>(_onCardSwiped);
  }

  Future<void> _onRequested(HomeEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final profiles = await fetchHomeUsersUseCase.call();
      emit(HomeLoaded(profiles: profiles));
    } catch (error) {
      emit(HomeError(message: 'Unable to load profiles. Pull to refresh.'));
    }
  }

  void _onCardSwiped(HomeCardSwiped event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final loaded = state as HomeLoaded;
      final nextProfiles = loaded.profiles.length > 1
          ? loaded.profiles.sublist(1)
          : <UserProfile>[];
      emit(HomeLoaded(profiles: nextProfiles));
    }
  }
}
