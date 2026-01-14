import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../api/api_service.dart';
import '../../../di/service_locator.dart';

part 'dynamic_list_provider.freezed.dart';

// 1. Define the state for this component
@freezed
class DynamicListState with _$DynamicListState {
  const factory DynamicListState.loading() = _Loading;
  const factory DynamicListState.error(String message) = _Error;
  const factory DynamicListState.success(List<dynamic> items) = _Success;
}

// 2. Create the StateNotifier
class DynamicListNotifier extends StateNotifier<DynamicListState> {
  // Now it takes the URL directly
  final String url;
  final ApiService _apiService = sl<ApiService>();

  DynamicListNotifier(this.url) : super(const DynamicListState.loading()) {
    _fetch();
  }

  Future<void> _fetch() async {
    try {
      // It fetches using the URL it was given
      final items = await _apiService.get(url);
      if (items is List) {
        state = DynamicListState.success(items);
      } else {
        state = const DynamicListState.error("Invalid data format received.");
      }
    } catch (e) {
      state = DynamicListState.error(e.toString());
    }
  }
}

// 3. The .family provider
// --- FIX IS HERE: The family now takes a String as its parameter ---
final dynamicListProvider = StateNotifierProvider.autoDispose
    .family<DynamicListNotifier, DynamicListState, String>((ref, url) {
  return DynamicListNotifier(url);
});