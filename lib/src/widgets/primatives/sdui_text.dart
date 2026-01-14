import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/screen_state_provider.dart';

class SduiText extends ConsumerWidget {
  final String text;
  final TextStyle? style;

  const SduiText({Key? key, required this.text, this.style}) : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    final textOrBinding = props['text'] as String? ?? '';

    // The new logic checks if the string *contains* any '{{...}}' bindings.
    if (textOrBinding.contains('{{')) {
      return Consumer(
        builder: (context, ref, child) {
          // Watch the entire values map because one string could have multiple bindings.
          final stateValues = ref.watch(screenStateProvider(initialState).select((s) => s.values));
          
          // Use a RegExp to find all occurrences of {{...}}
          final interpolatedText = textOrBinding.replaceAllMapped(
            RegExp(r'\{\{state\.(\w+)\}\}'), 
            (match) {
              final key = match.group(1)!; // Extract the key (e.g., 'amount')
              // Look up the value in the state map and convert to string.
              // Provide a fallback '...' if not found.
              return stateValues[key]?.toString() ?? '...';
            }
          );
          
          return Text(interpolatedText, style: _mapStyle(context, props['style']));
        },
      );
    }

    // It's just static text
    return SduiText(text: textOrBinding, style: _mapStyle(context, props['style']));
  }
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // This part of the code is now only for purely static text, so no Consumer is needed.
    // The Consumer is now correctly placed inside the `fromJson` factory for dynamic text.
    return Text(text, style: style);
  }

  static TextStyle? _mapStyle(BuildContext context, String? styleName) {
    switch (styleName) {
      case 'headline6':
        return Theme.of(context).textTheme.headlineSmall;
      default:
        return Theme.of(context).textTheme.bodyMedium;
    }
  }
}