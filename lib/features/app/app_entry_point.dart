import 'dart:async';

import 'package:FAD/core/config/app_config.dart';
import 'package:FAD/features/app/app_initializer.dart';
import 'package:FAD/features/app/my_app.dart';
import 'package:flutter/material.dart';

class AppEntryPoint {
  AppEntryPoint(AppConfiguration buildVariant) {
    envSettings = buildVariant;
    initializeStartUpDependenciesAndRun();
  }
  static AppConfiguration? envSettings;

  static Future<void> initializeStartUpDependenciesAndRun() async {
    await AppInitializer.init();

    runApp(
      const MyApp(),
    );
  }
}
