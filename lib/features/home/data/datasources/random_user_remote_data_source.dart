import 'package:dio/dio.dart';

import '../models/home_user_model.dart';

class RandomUserRemoteDataSource {
  final Dio dio;

  RandomUserRemoteDataSource({required this.dio});

  Future<List<HomeUserModel>> fetchProfiles() async {
    final response = await dio.get(
      'https://randomuser.me/api/',
      queryParameters: {'results': 20},
    );

    final data = response.data as Map<String, dynamic>?;
    final results = List<Map<String, dynamic>>.from(data?['results'] as List<dynamic>? ?? []);

    return results.map((json) => HomeUserModel.fromJson(json)).toList();
  }
}
