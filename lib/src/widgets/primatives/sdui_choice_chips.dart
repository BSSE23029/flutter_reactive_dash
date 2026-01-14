// lib/src/widgets/primatives/sdui_choice_chips.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/screen_state_provider.dart';

class SduiChoiceChips extends ConsumerWidget {
  final Map<String, dynamic> props;
  final Map<String, dynamic> initialState;

  const SduiChoiceChips({Key? key, required this.props, required this.initialState}) : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    return SduiChoiceChips(props: props, initialState: initialState);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The state key this widget will read from and write to.
    final stateKey = props['state_key'] as String;
    // The list of choices, e.g., [{'label': 'Expense', 'value': 'expense'}, ...]
    final options = (props['options'] as List).cast<Map<String, dynamic>>();

    // Watch the current value from the screen state.
    final selectedValue = ref.watch(screenStateProvider(initialState).select((s) => s.values[stateKey]));
    final notifier = ref.read(screenStateProvider(initialState).notifier);

    return Wrap(
      spacing: 8.0,
      children: options.map((option) {
        final label = option['label'] as String;
        final value = option['value'] as String;

        return ChoiceChip(
          label: Text(label),
          selected: selectedValue == value,
          onSelected: (isSelected) {
            if (isSelected) {
              // Update the central screen state when a new chip is selected.
              notifier.updateValue(stateKey, value);
            }
          },
          selectedColor: Theme.of(context).primaryColor,
          labelStyle: TextStyle(
            color: selectedValue == value ? Colors.black : Colors.white,
          ),
        );
      }).toList(),
    );
  }
}