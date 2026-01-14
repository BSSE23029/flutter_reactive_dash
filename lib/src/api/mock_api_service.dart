import 'dart:math';
import 'dart:convert';
import 'api_service.dart';
import 'mock_api_data.dart';

class MockApiService implements ApiService {
  final _latency = const Duration(milliseconds: 400);

  // MODIFIED: Added a real implementation for GET
  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParams}) async {
    print("📡 [MockApiService] GET: '$path'");
    await Future.delayed(_latency);

    if (!mockApiResponses.containsKey(path)) {
      print("   ❌ ERROR 404: Path not found.");
      throw Exception('Mock API Error: 404 - Path not found for $path');
    }
    
    print("   ✅ SUCCESS: Returning data for GET request.");
    // We need to return a copy to prevent state from leaking between calls
    return jsonDecode(jsonEncode(mockApiResponses[path]));
  }

  @override
  Future<dynamic> post(String path, {required Map<String, dynamic> body}) async {
    print("📡 [MockApiService] POST: '$path' with body: ${jsonEncode(body)}");
    await Future.delayed(_latency);

    if (Random().nextDouble() < 0.1) {
      print("   ❌ ERROR 500: Simulating random server error.");
      throw Exception('Mock API Error: 500 - Internal Server Error');
    }

    if (!mockApiResponses.containsKey(path)) {
      print("   ❌ ERROR 404: Path not found.");
      throw Exception('Mock API Error: 404 - Path not found for $path');
    }
    
    print("   ✅ SUCCESS: Returning data for POST request.");
    // Return a copy
    return jsonDecode(jsonEncode(mockApiResponses[path]));
  }
}