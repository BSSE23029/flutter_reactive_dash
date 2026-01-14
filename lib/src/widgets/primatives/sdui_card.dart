import 'package:flutter/material.dart';
// FIX: Corrected relative import path.
import '../../engine/sdui_widget_builder.dart';

class SduiCard extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsets padding;

  const SduiCard({Key? key, required this.children, required this.padding}) : super(key: key);

  static Widget fromMultiChildJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    
    final paddingValues = (props['padding'] as String? ?? '0,0,0,0').split(',');
    final padding = EdgeInsets.fromLTRB(
      double.parse(paddingValues[0]),
      double.parse(paddingValues[1]),
      double.parse(paddingValues[2]),
      double.parse(paddingValues[3]),
    );
      
    return SduiCard(
      padding: padding,
      children: buildChildren(context, props['children'] ?? [], initialState),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }
}