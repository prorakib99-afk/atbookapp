import 'package:atbookapp/features/auth/domain/repositories/auth_repositories.dart';
import '../../data/models/login_request.dart';
import '../../data/models/login_response.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<LoginResponse> call(LoginRequest request) {
    return repository.login(request);
  }
}
