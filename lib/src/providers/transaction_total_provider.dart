// lib/src/providers/transaction_total_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screen_state_provider.dart';

// This provider takes the screen's initial state as a family parameter,
// just like our main screenStateProvider. This ensures it's watching the correct state.
final transactionTotalProvider = Provider.family<double, Map<String, dynamic>>((ref, initialState) {
  
  // 1. Watch the specific list of transactions within the main screen state.
  final transactions = ref.watch(
    screenStateProvider(initialState).select((state) {
      // Safely access the list, defaulting to an empty list if it's null or not a list.
      final dynamic values = state.values['transactions'];
      return values is List ? List<Map<String, dynamic>>.from(values.map((e) => Map<String, dynamic>.from(e))) : <Map<String, dynamic>>[];
    })
  );

  print("🔄 [transactionTotalProvider] Recalculating total. Found ${transactions.length} transactions.");

  // 2. If the list is empty, the total is 0.
  if (transactions.isEmpty) {
    return 0.0;
  }

  // 3. Calculate the sum.
  // We use fold for a robust summation.
  final total = transactions.fold<double>(0.0, (previousValue, element) {
    // Ensure 'amount' is a number, defaulting to 0 if not.
    final amount = (element['amount'] as num?)?.toDouble() ?? 0.0;
    return previousValue + amount;
  });
  
  print("      💰 Calculated Total: $total");
  return total;
});