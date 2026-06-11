import 'package:bloc/bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../../domain/usecases/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final GetStorage storage = GetStorage();

  AuthBloc(this.loginUseCase) : super(AuthInitial()) {
    on<LoginRequested>(_login);
    on<LogoutRequested>(_logout);
  }

  Future<void> _login(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());

      final result = await loginUseCase(event.request);

      await storage.write(
        'access_token',
        result.accessToken,
      );

      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _logout(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await storage.remove('access_token');

    emit(AuthLoggedOut());
  }
}