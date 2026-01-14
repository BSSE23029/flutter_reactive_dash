import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/screen_state_provider.dart';

class SduiButton extends ConsumerWidget {
  final Map<String, dynamic> props;
  final Map<String, dynamic> initialState;

  const SduiButton({Key? key, required this.props, required this.initialState}) : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    return SduiButton(props: props, initialState: initialState);
  }

  // --- NEW: Simple expression evaluator ---
  bool _evaluateCondition(Map<String, dynamic> condition, Map<String, dynamic> stateValues) {
    final conditions = (condition['conditions'] as List).cast<Map<String, dynamic>>();
    // 'AND' logic: all conditions must be true
    for (var cond in conditions) {
      final key = (cond['key'] as String).replaceFirst('state.', '');
      final op = cond['op'] as String;
      final value = cond['value'];
      
      final stateValue = stateValues[key]?.toString() ?? '';

      switch (op) {
        case 'isNotEmpty':
          if (stateValue.isEmpty) return false;
          break;
        case 'length >':
          if (stateValue.length <= (value as int)) return false;
          break;
        // Add more operators here as needed (e.g., '==', 'contains')
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the whole state, as the condition might depend on multiple values
    final screenState = ref.watch(screenStateProvider(initialState));
    final notifier = ref.read(screenStateProvider(initialState).notifier);

    bool isEnabled = true; // Default to enabled
    if (props.containsKey('enabled_if')) {
      final condition = props['enabled_if'] as Map<String, dynamic>;
      isEnabled = _evaluateCondition(condition, screenState.values);
    }

    bool isLoading = false;
    final loadingActionId = props['loading_if'] as String?;
    if (loadingActionId != null) {
      isLoading = screenState.actionLoadingStatus[loadingActionId] ?? false;
    }
    
    final action = props['action'] as Map<String, dynamic>?;

    return ElevatedButton(
      onPressed: isEnabled && !isLoading && action != null
          ? () => notifier.handleAction(action)
          : null,
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            )
          : Text(props['text'] ?? 'Button'),
    );
  }
}