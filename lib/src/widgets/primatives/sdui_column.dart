import 'package:flutter/material.dart';
import '../../engine/sdui_widget_builder.dart';

class SduiColumn extends StatelessWidget {
  final List<Widget> children;
  const SduiColumn({Key? key, required this.children}) : super(key: key);

  static Widget fromMultiChildJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    print("   🏗️ [SduiColumn.fromMultiChildJson] Creating widget.");
    final paddingValues = (props['padding'] as String? ?? '0,0,0,0').split(',');
    final padding = EdgeInsets.fromLTRB(
      double.parse(paddingValues[0]),
      double.parse(paddingValues[1]),
      double.parse(paddingValues[2]),
      double.parse(paddingValues[3]),
    );
      
    return Padding(
      padding: padding,
      child: SduiColumn(
        children: buildChildren(context, props['children'] ?? [], initialState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min, // Critical for Columns inside SingleChildScrollView
      children: children,
    );
  }
}