import 'dart:async';
import 'dart:developer';
import 'package:app_architecture/app.dart';
import 'package:app_architecture/core/bloc/bloc_observer.dart';
import 'package:app_architecture/core/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      Bloc.observer = MyBlocObserver();
      await dotenv.load(fileName: '.env');
      await initDependencies();
      runApp(const App());
    },
    (error, stackTrace) {
      log("run zoned guard error:$error");
      log("run zoned guard stack trace:$stackTrace");
    },
  );
}
