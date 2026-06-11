import 'package:atbookapp/features/auth/data/datasource/data_source.dart';
import 'package:atbookapp/features/auth/data/models/login_request.dart';
import 'package:atbookapp/features/auth/data/models/login_response.dart';
import 'package:atbookapp/features/auth/domain/repositories/auth_repositories.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource datasource;

  AuthRepositoryImpl(this.datasource);

  @override
  Future<LoginResponse> login(LoginRequest request) {
    return datasource.login(request);
  }
}
