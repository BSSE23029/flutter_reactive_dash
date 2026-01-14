import 'package:flutter/material.dart';
import 'widget_registry.dart';
import 'dart:convert';

// The main recursive builder.
class SduiWidgetBuilder extends StatelessWidget {
  final Map<String, dynamic> json;
  final Map<String, dynamic> initialState;

  const SduiWidgetBuilder({
    Key? key,
    required this.json,
    required this.initialState,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("🏗️ [SduiWidgetBuilder] Build called with JSON: ${jsonEncode(json)}");
    return _buildSduiWidget(context, json, initialState);
  }
}

// Helper function to build a widget from JSON.
Widget _buildSduiWidget(
    BuildContext context, Map<String, dynamic> json, Map<String, dynamic> initialState) {
  final type = json['type'] as String?;
  print("   🔧 [_buildSduiWidget] Processing widget. Type: '$type'");
  if (type == null) {
    print("   ⚠️ WARNING: Widget type is null. Returning empty widget.");
    return const SizedBox.shrink();
  }

  final builder = widgetRegistry[type];
  if (builder == null) {
    print("   ❌ ERROR: Unknown widget type: '$type'.");
    return Text('Unknown widget type: $type');
  }

  // Robustly "flatten" the props map.
  final props = Map<String, dynamic>.from(json);
  if (props['properties'] is Map<String, dynamic>) {
    props.addAll(props['properties'] as Map<String, dynamic>);
  }
  props.remove('properties'); // Clean up the now-redundant key.
  
  print("      📦 Final props for '$type': ${jsonEncode(props)}");

  return builder(context, props, initialState);
}

// Helper for building lists of children
List<Widget> buildChildren(
    BuildContext context, List<dynamic> childrenJson, Map<String, dynamic> initialState) {
  print("      👶 Building ${childrenJson.length} children...");
  return childrenJson
      .map((childJson) {
        final safeChildJson = Map<String, dynamic>.from(childJson);
        return _buildSduiWidget(context, safeChildJson, initialState);
      })
      .toList();
}


// Helper for the AppBar
class SduiAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Map<String, dynamic> json;
  final Map<String, dynamic> initialState;

  const SduiAppBar({Key? key, required this.json, required this.initialState}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("   🏗️ Building SduiAppBar...");
    return SduiWidgetBuilder(json: json, initialState: initialState);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}