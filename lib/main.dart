import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/di/service_locator.dart';
import 'src/app.dart'; // Updated import

void main() {
  // Setup GetIt Service Locator BEFORE running the app
  setupServiceLocator(useMock: true);

  runApp(const ProviderScope(child: MyApp()));
}
