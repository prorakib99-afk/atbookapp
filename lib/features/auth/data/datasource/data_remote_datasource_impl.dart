import 'package:dio/dio.dart';
import 'data_source.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    final response = await dio.post("/api/auth/login", data: request.toJson());

    return LoginResponse.fromJson(response.data);
  }
}
