import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/screen_state.dart';
import '../actions/action_handler.dart';
import 'dart:convert';

typedef ComponentRegistry = Map<String, Refreshable>;

class ScreenStateNotifier extends StateNotifier<ScreenState> {
  late final ActionHandler _actionHandler;
  final Ref ref;
  final ComponentRegistry _componentRegistry = {};

  ScreenStateNotifier(this.ref, Map<String, dynamic> initialState)
      : super(ScreenState(values: initialState)) {
    print("✅ [ScreenStateNotifier] Created with initial state: ${jsonEncode(initialState)}");
    _actionHandler = ActionHandler(ref: ref, notifier: this);
  }

  Future<void> handleAction(Map<String, dynamic> action) async {
    print(" delegating action to handler...");
    await _actionHandler.handle(action);
  }

  void updateValue(String key, dynamic value) {
    print("🔄 [ScreenStateNotifier] Updating value. Key: '$key', New Value: '${jsonEncode(value)}'");
    final newValues = Map<String, dynamic>.from(state.values);
    newValues[key] = value;
    state = state.copyWith(values: newValues);
  }

  void setActionLoading(String actionId, bool isLoading) {
    print("🔄 [ScreenStateNotifier] Setting loading status for action '$actionId' to $isLoading");
    final newStatus = Map<String, bool>.from(state.actionLoadingStatus);
    newStatus[actionId] = isLoading;
    state = state.copyWith(actionLoadingStatus: newStatus);
  }

  void clearValues(List<String> keys) {
    print("🔄 [ScreenStateNotifier] Clearing values for keys: $keys");
    final newValues = Map<String, dynamic>.from(state.values);
    for (var key in keys) {
      newValues.remove(key); // Also handle clearing text fields
      newValues[key] = '';
    }
    state = state.copyWith(values: newValues);
  }

  // --- NEW METHODS ---
  void addToList(String key, Map<String, dynamic> item) {
    print("🔄 [ScreenStateNotifier] Adding item to list '$key': ${jsonEncode(item)}");
    final currentList = List<Map<String, dynamic>>.from(state.values[key] ?? []);
    currentList.insert(0, item); // Add to the top
    updateValue(key, currentList);
  }

  void removeFromList(String listKey, String itemIdKey, dynamic itemIdValue) {
    print("🔄 [ScreenStateNotifier] Removing item from list '$listKey' where '$itemIdKey' is '$itemIdValue'");
    final currentList = List<Map<String, dynamic>>.from(state.values[listKey] ?? []);
    currentList.removeWhere((item) => item[itemIdKey] == itemIdValue);
    updateValue(listKey, currentList);
  }

  void registerComponent(String id, Refreshable provider) {
    _componentRegistry[id] = provider;
  }
  
  void unregisterComponent(String id) {
    _componentRegistry.remove(id);
  }

  Refreshable? findProviderByComponentId(String id) {
    return _componentRegistry[id];
  }
}

final screenStateProvider =
    StateNotifierProvider.family.autoDispose<ScreenStateNotifier, ScreenState, Map<String, dynamic>>((ref, initialState) {
  return ScreenStateNotifier(ref, initialState);
});