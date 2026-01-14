import 'package:freezed_annotation/freezed_annotation.dart';

part 'screen_state.freezed.dart';

@freezed
class ScreenState with _$ScreenState {
  const factory ScreenState({
    // The dynamic key-value store for widget state (e.g., text fields)
    @Default({}) Map<String, dynamic> values,

    // Tracks loading status for actions that have an 'id'
    @Default({}) Map<String, bool> actionLoadingStatus,
  }) = _ScreenState;
}