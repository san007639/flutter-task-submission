import '../entities/user_profile.dart';
import '../repositories/home_repository.dart';

class FetchHomeUsersUseCase {
  final HomeRepository repository;

  FetchHomeUsersUseCase({required this.repository});

  Future<List<UserProfile>> call() async {
    return repository.fetchProfiles();
  }
}
