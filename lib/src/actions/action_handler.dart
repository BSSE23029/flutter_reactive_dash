import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/api_service.dart';
import '../di/service_locator.dart';
import '../navigation/navigation_service.dart';
import '../providers/screen_state_provider.dart';
import '../screens/sdui_screen.dart';
import 'dart:math';

class ActionHandler {
  final Ref ref;
  final ScreenStateNotifier notifier;

  ActionHandler({required this.ref, required this.notifier});

  // MODIFIED: Added optional apiResponse parameter
  Future<void> handle(Map<String, dynamic> action, {dynamic apiResponse}) async {
    final type = action['type'];
    final payload = action['payload'] as Map<String, dynamic>;
    final actionId = action['id'] as String?;

    print("➡️ [ActionHandler] Handling action. Type: '$type', ID: '$actionId'");

    // --- NEW: Handle a list of actions ---
    if (type == 'CHAIN') {
      final actions = (payload['actions'] as List).cast<Map<String, dynamic>>();
      print("   ⛓️ Executing a chain of ${actions.length} actions.");
      for (final chainedAction in actions) {
        await handle(chainedAction, apiResponse: apiResponse);
      }
      return;
    }

    switch (type) {
      case 'API_CALL':
        await _handleApiCall(actionId, payload);
        break;

      case 'CLEAR_STATE':
        final keys = List<String>.from(payload['keys']);
        print("   🧹 Clearing state for keys: $keys");
        notifier.clearValues(keys);
        break;

      case 'RELOAD_COMPONENT':
        final targetId = payload['target_id'] as String;
        print("   🔄 Requesting reload for component with ID: '$targetId'");
        final providerToRefresh = notifier.findProviderByComponentId(targetId);
        if (providerToRefresh != null) {
          ref.refresh(providerToRefresh);
        }
        break;

      case 'NAVIGATE':
        _handleNavigate(payload);
        break;

      // --- NEW ACTIONS ---
      case 'SET_STATE':
        final key = payload['key'] as String;
        dynamic value = payload['value'];
        // Check for special binding to API response
        if (value is String && value == '{{response.data}}') {
          print("   ⬇️ Using data from API response.");
          value = apiResponse;
        }
        notifier.updateValue(key, value);
        break;

      case 'ADD_TO_LIST':
        final key = payload['key'] as String;
        final value = _interpolateBody(payload['value'] as Map<String, dynamic>);
        notifier.addToList(key, value);
        break;

      case 'REMOVE_FROM_LIST':
        final listKey = payload['list_key'] as String;
        final itemIdKey = payload['item_id_key'] as String;
        final itemIdValue = payload['item_id_value']; // This will be interpolated by the component
        notifier.removeFromList(listKey, itemIdKey, itemIdValue);
        break;

      default:
        print("   ⚠️ WARNING: Unknown action type '$type'");
    }
  }

  void _handleNavigate(Map<String, dynamic> payload) {
    final screenId = payload['screenId'] as String;
    final dynamic untypedData = payload['data'];
    final Map<String, dynamic>? data = untypedData == null ? null : Map<String, dynamic>.from(untypedData);
    
    print("   ➡️ Navigating to screen '$screenId'");
    if (data != null) {
      print("      📊 With navigation state: ${jsonEncode(data)}");
    }

    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (_) => SduiScreen(screenId: screenId, navigationState: data),
      ),
    );
  }

  Future<void> _handleApiCall(String? actionId, Map<String, dynamic> payload) async {
    final api = sl<ApiService>();

    if (actionId != null) {
      notifier.setActionLoading(actionId, true);
    }

    try {
      final url = payload['url'] as String;
      final method = payload['method'] as String;
      final body = _interpolateBody(payload['body'] as Map<String, dynamic>);

      print("   📡 Making API call: $method $url");
      
      // MODIFIED: Capture the response from the API call
      final response = await api.post(url, body: body);
      print("   ✅ API Call to $url successful. Response: ${jsonEncode(response)}");

      final onSuccessActions = payload['on_success'] as List<dynamic>?;
      if (onSuccessActions != null) {
        print("   ✅ Triggering ${onSuccessActions.length} success action(s).");
        for (var successAction in onSuccessActions) {
          // MODIFIED: Pass the response to the success actions
          await handle(successAction, apiResponse: response);
        }
      }
    } catch (e) {
      print("   ❌ API Call Failed: $e");
    } finally {
      if (actionId != null) {
        notifier.setActionLoading(actionId, false);
      }
    }
  }

    Map<String, dynamic> _interpolateBody(Map<String, dynamic> bodyTemplate) {
    final currentStateValues = notifier.state.values;
    final interpolatedBody = <String, dynamic>{};
    print("   🔧 Interpolating body/value...");

    // First pass: interpolate all values from state or random placeholders
    bodyTemplate.forEach((key, value) {
      if (value is String && value.startsWith('{{') && value.endsWith('}}')) {
        final placeholder = value.substring(2, value.length - 2);

        if (placeholder.startsWith('state.')) {
          final stateKey = placeholder.replaceFirst('state.', '');
          interpolatedBody[key] = currentStateValues[stateKey];
        } else if (placeholder == 'random.id') {
          interpolatedBody[key] = 'tx_${Random().nextInt(10000)}';
        }
      } else {
        interpolatedBody[key] = value;
      }
    });

    // --- NEW LOGIC: Second pass for conditional logic ---
    // Ensure amount is a number
    if (interpolatedBody.containsKey('amount')) {
      final amountValue = interpolatedBody['amount'];
      interpolatedBody['amount'] = double.tryParse(amountValue?.toString() ?? '0.0') ?? 0.0;
    }

    // Adjust amount sign based on type
    if (interpolatedBody['type'] == 'expense' && interpolatedBody.containsKey('amount')) {
      final currentAmount = interpolatedBody['amount'] as double;
      // Make sure we don't flip it if it's already negative
      if (currentAmount > 0) {
        interpolatedBody['amount'] = -currentAmount;
      }
    }

    print("      ✅ Final Body/Value: ${jsonEncode(interpolatedBody)}");
    return interpolatedBody;
  }
}