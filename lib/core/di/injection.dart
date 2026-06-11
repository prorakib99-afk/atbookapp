import 'package:atbookapp/features/auth/data/datasource/data_remote_datasource_impl.dart';
import 'package:atbookapp/features/auth/domain/repositories/auth_repositories.dart';
import 'package:atbookapp/features/auth/domain/repositories/auth_repositories_impl.dart';
import 'package:atbookapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import '../network/dio_client.dart';
import '../../features/auth/data/datasource/data_source.dart';

import '../../features/auth/domain/usecases/login_usecase.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Dio
  sl.registerLazySingleton(() => DioClient());

  // Datasource
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<DioClient>().dio),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );

  // UseCase
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));

  // Bloc
  sl.registerFactory(() => AuthBloc(sl<LoginUseCase>()));
}
