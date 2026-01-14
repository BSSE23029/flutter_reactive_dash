// In lib/src/engine/widget_registry.dart

import 'package:flutter/material.dart';
import '../widgets/primatives/sdui_button.dart';
import '../widgets/primatives/sdui_card.dart';
import '../widgets/primatives/sdui_choice_chips.dart';
import '../widgets/primatives/sdui_column.dart';
import '../widgets/primatives/sdui_spacer.dart';
import '../widgets/primatives/sdui_text.dart';
import '../widgets/primatives/sdui_text_field.dart';
import '../widgets/smart_widgets/dynamic_list/sdui_dynamic_list.dart';
import '../widgets/smart_widgets/transaction_tile/sdui_transaction_tile.dart';

typedef SduiWidgetBuilderFunc = Widget Function(
    BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState);

Widget _buildAppBar(BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
  return AppBar(
    title: SduiText.fromJson(context, {'text': props['title']}, initialState),
  );
}

final Map<String, SduiWidgetBuilderFunc> widgetRegistry = {
  // Container/Layout Widgets
  'column': SduiColumn.fromMultiChildJson,
  'card': SduiCard.fromMultiChildJson,
  'spacer': SduiSpacer.fromJson,
  
  // Primitive Widgets
  'text': SduiText.fromJson,
  'text_field': SduiTextField.fromJson,
  'button': SduiButton.fromJson,
  'choice_chips': SduiChoiceChips.fromJson, // <-- REGISTER NEW WIDGET
  
  // Smart Widgets (data-fetching)
  'dynamic_list': SduiDynamicList.fromJson,
  
  // Template Widgets (for use inside other widgets)
  'transaction_tile': SduiTransactionTile.fromJson,

  // Special Widgets
  'app_bar': _buildAppBar,
};