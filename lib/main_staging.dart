import 'dart:async';
import 'dart:developer';
import 'package:app_architecture/app.dart';
import 'package:app_architecture/config/flavors.dart';
import 'package:app_architecture/core/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  F.appFlavor = Flavor.staging;
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await dotenv.load(fileName: ".env");
      await initDependencies();
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
      };
      runApp(const App());
    },
    (error, stackTrace) {
      log("staging error: $error");
      log("staging Stack Trace: $stackTrace");
    },
  );
}
