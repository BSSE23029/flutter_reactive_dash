import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/screen_state_provider.dart';
import '../../../engine/sdui_widget_builder.dart';

class SduiDynamicList extends ConsumerWidget {
  final Map<String, dynamic> props;
  final Map<String, dynamic> initialState;

  const SduiDynamicList({Key? key, required this.props, required this.initialState})
      : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    return SduiDynamicList(props: props, initialState: initialState);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataBinding = props['data_binding'] as String;
    final stateKey = dataBinding.replaceFirst('state.', '');
    
    final dynamic itemsDynamic = ref.watch(screenStateProvider(initialState).select((s) => s.values[stateKey]));
    
    final items = (itemsDynamic is List) ? List<dynamic>.from(itemsDynamic) : [];
    
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final itemTemplate = Map<String, dynamic>.from(props['item_template']);
        
        final itemProps = Map<String, dynamic>.from(itemTemplate['properties'] ?? {});
        itemProps['itemData'] = item;

        // --- THE FIX IS HERE ---
        // Iterate over all properties in the template and interpolate any that are actions.
        final itemMap = item is Map<String, dynamic> ? item : <String, dynamic>{};
        itemProps.forEach((key, value) {
          if (key.toString().endsWith('_action') && value is Map) {
            final actionTemplate = Map<String, dynamic>.from(value);
            // Replace the original action with the interpolated one.
            itemProps[key] = _interpolateAction(actionTemplate, itemMap);
            print("         ➡️ [SduiDynamicList] Interpolated action '$key' for item $index: ${jsonEncode(itemProps[key])}");
          }
        });

        final finalJson = {
          'type': itemTemplate['type'],
          'properties': itemProps,
        };

        return SduiWidgetBuilder(json: finalJson, initialState: initialState);
      },
    );
  }

  Map<String, dynamic> _interpolateAction(Map<String, dynamic> actionTemplate, Map<String, dynamic> itemData) {
    final String jsonString = jsonEncode(actionTemplate);
    String interpolatedString = jsonString;

    // This regex looks for "{{item.some_key}}" inside a JSON string.
    final regex = RegExp(r'"\{\{item\.(\w+)\}\}"');
    interpolatedString = interpolatedString.replaceAllMapped(regex, (match) {
        final key = match.group(1)!;
        final value = itemData[key];
        // We must re-encode the value to ensure it's a valid JSON literal.
        // This correctly handles strings, numbers, booleans, etc.
        return jsonEncode(value);
    });

    final decodedJson = jsonDecode(interpolatedString);
    return Map<String, dynamic>.from(decodedJson);
  }
}