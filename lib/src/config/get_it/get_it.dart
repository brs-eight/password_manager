import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:password_manager/src/config/routing/router.dart';
import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/data/repository/local_db.dart';
import 'package:password_manager/src/data/repository/password_repository.dart';
import 'package:password_manager/src/domain/services/local_database/db_abstract.dart';
import 'package:password_manager/src/domain/services/cryptor/cryptor_service.dart';
import 'package:password_manager/src/domain/services/cryptor/decrytor.dart';
import 'package:password_manager/src/domain/services/cryptor/encryptor.dart';
import 'package:talker_bloc_logger/talker_bloc_logger_observer.dart';
import 'package:talker_bloc_logger/talker_bloc_logger_settings.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Class that contains setup via GetIt for all 'services',
/// Such as network, logger, some special classes, etc
class ServiceLocator {
  /// Returns servicelocator for usage
  GetIt get getIt => _getIt;

  final GetIt _getIt = GetIt.I;

  /// Setup all the services via GetIt
  Future<void> setupServices() async {
    // Logic level
    _setupLogger();
    _setupNetwork();
    // UI level
    _setupRouting();
    // Cryptography setup
    _setupCryptography();
    // LocalDatabase setup
    await _setupLocalDatabase();

    await getIt.allReady();
  }

  Future<void> _setupLocalDatabase() async {
    /// Setup all the local database related things
    /// We using Hive as service, but have interface for LD
    try {
      final ILocalDataBase<Object> localDataBase = HiveLocalDatabase(
        locationName: localDatabaseName,
      );
      getIt.registerSingleton<ILocalDataBase<Object>>(localDataBase);
      // Register password repository which uses local DB and cryptor
      if (getIt.isRegistered<CryptorService>()) {
        getIt.registerSingleton<PasswordRepository>(
          PasswordRepository(
            localDb: localDataBase,
            cryptor: getIt.get<CryptorService>(),
          ),
        );
      }
    } catch (e) {
      //TODO unfallable localdb
    }
  }

  /// Setup all the Cryptography services
  /// Encryptor, decryptor
  void _setupCryptography() {
    try {
      // Load dotenv important keys
      final String key = dotenv.get(EnvVarNames.ENCRYPTORKEY.name);
      final int vectorValue = dotenv.getInt(EnvVarNames.IVLENGTH.name);

      final Encryptor encryptor = Encryptor(key: key, vectorValue: vectorValue);

      final Decryptor decryptor = Decryptor(key: key, vectorValue: vectorValue);

      getIt.registerSingleton<CryptorService>(
        CryptorService(encryptor: encryptor, decryptor: decryptor),
      );
    } catch (e) {
      //TODO make unfallable
    }
  }

  /// Setup logger instrument for basic flutter errors
  /// And for bloc errors
  void _setupLogger() {
    try {
      // Basic talker initialization
      final TalkerSettings talkerSettings = TalkerSettings();
      final talker = TalkerFlutter.init(settings: talkerSettings);

      // Bloc talker initialization
      final TalkerBlocLoggerSettings talkerBlocLoggerSettings =
          TalkerBlocLoggerSettings(
            enabled: true,
            printEventFullData: false,
            printStateFullData: false,
            printChanges: true,
            printClosings: true,
            printCreations: true,
            printEvents: true,
            printTransitions: true,
          );
      Bloc.observer = TalkerBlocObserver(settings: talkerBlocLoggerSettings);

      _getIt.registerSingleton<Talker>(talker);
    } catch (e) {
      //! TODO: make fallback realisation if broke
    }
  }

  /// Setup all the services related to network
  /// Dio, logger for dio and etc
  void _setupNetwork() {
    try {
      BaseOptions baseOptions = BaseOptions();
      final Dio dio = Dio(baseOptions);

      // Talker logging for dio network usage
      dio.interceptors.add(
        TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: true,
            printResponseMessage: true,
          ),
        ),
      );

      _getIt.registerLazySingleton<Dio>(() => dio);
    } catch (e) {
      //! TODO: create fallback if dio broke
    }
  }

  void _setupRouting() {
    try {
      GoRouter router = MyRouterConfig().router;
      getIt.registerSingleton<GoRouter>(router);
    } catch (e) {
      //! TODO: make fallback for routing errors
    }
  }
}
