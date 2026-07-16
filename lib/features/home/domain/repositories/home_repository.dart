import '../entities/user_profile.dart';

abstract class HomeRepository {
  Future<List<UserProfile>> fetchProfiles();
}
