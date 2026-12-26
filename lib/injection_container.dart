import 'package:flutter_templet/src/core/api/netwok_info.dart';
import 'package:flutter_templet/src/data/auth/data/datasources/auth_user_remote_date_source.dart';
import 'package:flutter_templet/src/data/auth/data/repositories/user_auth_repository_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'src/core/api/api_consumer.dart';
import 'src/core/api/app_interceptors.dart';
import 'src/core/api/dio_consumer.dart';

final sl = GetIt.instance;
final navigatorKey = GlobalKey<NavigatorState>();

Future<void> init() async {
  sl.registerLazySingleton<GlobalKey<NavigatorState>>(
    () => navigatorKey,
  ); //sl.registerFactory(() => CartCubit());
  ///! Core
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(connectionChecker: sl()),
  );
  // Your cubit registrations
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: sl()));
  sl.registerLazySingleton(() => DioConsumer(client: sl()));

  ///! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => AppIntercepters());
  sl.registerLazySingleton(
    () => LogInterceptor(
      request: true,
      requestBody: false,
      requestHeader: false,
      responseBody: false,
      responseHeader: false,
      error: true,
    ),
  );
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance());
  sl.registerLazySingleton(() => Dio());

  // Cubit
  // Datasources
  sl.registerLazySingleton(() => AuthUserRemoteDataSource(dioConsumer: sl()));

  // Repository
  sl.registerLazySingleton(
    () => AuthUserRepository(dataSource: sl(), networkInfo: sl()),
  );
}
