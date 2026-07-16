import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/random_user_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final RandomUserRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<UserProfile>> fetchProfiles() async {
    return remoteDataSource.fetchProfiles();
  }
}
