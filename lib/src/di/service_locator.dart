import 'package:get_it/get_it.dart';
// FIX: Corrected relative import paths.
import '../api/api_service.dart';
import '../api/mock_api_service.dart';

final sl = GetIt.instance; // sl stands for Service Locator

void setupServiceLocator({bool useMock = true}) {
  // Avoid re-registering if already setup (useful for hot reloads/tests)
  if (sl.isRegistered<ApiService>()) {
    return;
  }

  if (useMock) {
    // During development, we register the Mock implementation
    sl.registerLazySingleton<ApiService>(() => MockApiService());
  } else {
    // For a production build, we would register the real Dio implementation
    // sl.registerLazySingleton<ApiService>(() => DioApiService());
  }
}