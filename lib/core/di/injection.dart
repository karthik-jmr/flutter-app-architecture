import 'package:app_architecture/core/network/network_client.dart';
import 'package:app_architecture/core/theme/bloc/theme_bloc.dart';
import 'package:app_architecture/core/theme/data/repository/theme_repository_impl.dart';
import 'package:app_architecture/core/theme/domain/repository/theme_repository.dart';
import 'package:app_architecture/l10n/bloc/cubit/locale_cubit.dart';
import 'package:app_architecture/l10n/data/locale_repository_impl.dart';
import 'package:app_architecture/l10n/domain/locale_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  Dio dio = Dio();
  BaseOptions baseOptions = BaseOptions(
    receiveTimeout: Duration(seconds: 40),
    connectTimeout: Duration(seconds: 40),
    baseUrl: dotenv.env['BASE_URL'].toString(),
  );
  dio.options = baseOptions;

  // local/cache storage
  final sharedPreferences = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton<SharedPreferences>(
    () => sharedPreferences,
  );


  //locale
  serviceLocator.registerLazySingleton<LocaleRepository>(()=>LocaleRepositoryImpl(sharedPreferences: serviceLocator()));
  serviceLocator.registerFactory<LocaleCubit>(()=>LocaleCubit(serviceLocator()));


  //theme
  serviceLocator.registerLazySingleton<ThemeRepository>(
    () => ThemeRepositoryImpl(storage: serviceLocator()),
  );

  //Dio
  serviceLocator.registerLazySingleton(() => dio);

  //Network
  serviceLocator.registerLazySingleton(() => NetworkClient(dio: dio));
  //Use

  //Bloc
  serviceLocator.registerFactory(() => ThemeBloc(serviceLocator()));
}
