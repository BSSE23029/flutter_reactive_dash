// // lib/src/services/persistence_service.dart

// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

// class PersistenceService {
//   late SharedPreferences _prefs;

//   // Must be called before using the service
//   Future<void> init() async {
//     _prefs = await SharedPreferences.getInstance();
//     print("✅ [PersistenceService] Initialized.");
//   }

//   // --- UI LAYOUT CACHING ---

//   Future<void> saveScreenLayout(String screenId, Map<String, dynamic> json) async {
//     final key = 'layout_$screenId';
//     final jsonString = jsonEncode(json);
//     await _prefs.setString(key, jsonString);
//     print("💾 [PersistenceService] Saved layout for '$screenId'.");
//   }

//   Future<Map<String, dynamic>?> getScreenLayout(String screenId) async {
//     final key = 'layout_$screenId';
//     final jsonString = _prefs.getString(key);
//     if (jsonString != null) {
//       print("📦 [PersistenceService] Loaded layout for '$screenId' from cache.");
//       return jsonDecode(jsonString) as Map<String, dynamic>;
//     }
//     print("📦 [PersistenceService] No cached layout found for '$screenId'.");
//     return null;
//   }

//   // --- USER DATA PERSISTENCE ---

//   Future<void> saveScreenData(String screenId, Map<String, dynamic> data) async {
//     final key = 'data_$screenId';
//     // We only want to save the user-generated data, not the whole state
//     final dataToSave = {
//       'transactions': data['transactions'] ?? [],
//     };
//     final jsonString = jsonEncode(dataToSave);
//     await _prefs.setString(key, jsonString);
//      print("💾 [PersistenceService] Saved data for '$screenId'.");
//   }

//   Future<Map<String, dynamic>?> getScreenData(String screenId) async {
//     final key = 'data_$screenId';
//     final jsonString = _prefs.getString(key);
//     if (jsonString != null) {
//       print("📦 [PersistenceService] Loaded data for '$screenId' from cache.");
//       return jsonDecode(jsonString) as Map<String, dynamic>;
//     }
//      print("📦 [PersistenceService] No cached data found for '$screenId'.");
//     return null;
//   }
// }