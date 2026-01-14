import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/screen_state_provider.dart';

class SduiTransactionTile extends ConsumerWidget {
  final String title;
  final String amount;
  final String date;
  final bool isIncome;
  final Map<String, dynamic>? onTapAction; // Action for tapping the whole tile
  final Map<String, dynamic>? onDeleteAction; // Action for the delete button
  final Map<String, dynamic> initialState;

  const SduiTransactionTile({
    Key? key,
    required this.title,
    required this.amount,
    required this.date,
    required this.isIncome,
    required this.initialState,
    this.onTapAction,
    this.onDeleteAction,
  }) : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    final itemData = props['itemData'] as Map<String, dynamic>;
    
    // NEW: Check for specific actions within the props
    final onTapAction = props['on_tap_action'] as Map<String, dynamic>?;
    final onDeleteAction = props['on_delete_action'] as Map<String, dynamic>?;
    
    return SduiTransactionTile(
      title: itemData['description'] ?? 'No description',
      amount: (itemData['amount'] ?? 0.0).toStringAsFixed(2),
      date: itemData['date'] ?? '',
      isIncome: itemData['type'] == 'income',
      onTapAction: onTapAction,
      onDeleteAction: onDeleteAction,
      initialState: initialState,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final amountColor = isIncome ? Colors.green.shade400 : Colors.white;
    final icon = isIncome ? Icons.arrow_upward : Icons.arrow_downward;

    final tile = ListTile(
      leading: Icon(icon, color: amountColor),
      title: Text(title),
      subtitle: Text(date),
      trailing: Row(
        mainAxisSize: MainAxisSize.min, // Important for Row inside ListTile
        children: [
          Text(
            '${isIncome ? '+' : ''}$amount €',
            style: TextStyle(color: amountColor, fontWeight: FontWeight.bold),
          ),
          // --- NEW: DELETE BUTTON ---
          if (onDeleteAction != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.red.shade300),
              onPressed: () {
                print("      🗑️ [SduiTransactionTile] Delete Tapped! Handling action.");
                ref.read(screenStateProvider(initialState).notifier).handleAction(onDeleteAction!);
              },
            ),
        ],
      ),
    );

    if (onTapAction != null) {
      return InkWell(
        onTap: () {
          print("      👆 [SduiTransactionTile] Tapped! Handling action.");
          ref.read(screenStateProvider(initialState).notifier).handleAction(onTapAction!);
        },
        child: tile,
      );
    }
    
    return tile;
  }
}