import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:password_manager/src/ui/pages/home/cubit/passwords_cubit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:password_manager/src/config/get_it/get_it.dart';
import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/data/models/profile_model.dart';
import 'package:password_manager/src/data/repository/password_repository.dart';
import 'package:password_manager/src/data/repository/profile_repository.dart';
import 'package:password_manager/src/ui/pages/login/cubit/login_cubit.dart';
import 'package:talker_flutter/talker_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDir.path);

  await BoxCollection.open(localDatabaseName, {
    profileKeyName,
    passwordsKeyName,
  }, path: appDir.path);

  Hive.registerAdapter(PasswordModelAdapter());

  Hive.registerAdapter(ProfileModelAdapter());
  // Use .env for api keys, to make it private from user / other devs
  // To access var from .env use `dotenv.env['VAR_NAME']`.
  await dotenv.load(fileName: ".env");

  // Initialise Hive for local storage

  // Initialising all the services via setup them into GetIt and wait until ready
  ServiceLocator serviceLocator = ServiceLocator();
  await serviceLocator.setupServices();

  final GetIt getIt = serviceLocator.getIt;
  runApp(MyApp(getIt: getIt));
  // Starting our special zone, to catch errors via our logger
  // runZonedGuarded(() => runApp(MyApp(

  //   router: getIt.get<GoRouter>(),
  // )), (Object error, StackTrace stack) {
  //   getIt.get<Talker>().handle(error, stack, 'Uncaught app exception');
  // });
}

/// Initializing myApp, contains material app,
/// Configuration of router, theme, settings, Bloc providers
/// Doc will be continued..
class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.getIt});
  final GetIt getIt;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LoginCubit(
            passwordRepo: getIt.get<PasswordRepository>(),
            profileRepo: getIt.get<ProfileRepository>(),
          ),
        ),
        BlocProvider(
          create: (context) =>
              PasswordsCubit(passwordRepo: getIt.get<PasswordRepository>()),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: getIt.get<GoRouter>(),
        title: 'PWM',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
      ),
    );
  }
}
