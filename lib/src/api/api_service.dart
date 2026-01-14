// The contract for our API services.
// The app will depend on this interface, not the concrete implementation.
abstract class ApiService {
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParams});
  Future<dynamic> post(String path, {required Map<String, dynamic> body});
}