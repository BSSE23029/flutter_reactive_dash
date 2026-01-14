import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../engine/sdui_widget_builder.dart';
import '../api/api_service.dart';
import '../di/service_locator.dart';
import '../providers/screen_state_provider.dart';
import '../providers/transaction_total_provider.dart';
import 'dart:convert';

final screenJsonProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, screenId) {
  final apiService = sl<ApiService>();
  return apiService.get('/screens/$screenId').then((value) => value as Map<String, dynamic>);
});

// Convert to ConsumerStatefulWidget to properly manage initialization
class SduiScreen extends ConsumerStatefulWidget {
  final String screenId;
  final Map<String, dynamic>? navigationState;

  const SduiScreen({
    Key? key,
    required this.screenId,
    this.navigationState,
  }) : super(key: key);

  @override
  ConsumerState<SduiScreen> createState() => _SduiScreenState();
}

class _SduiScreenState extends ConsumerState<SduiScreen> {
  // Flag to ensure onLoad actions are only called once per screen instance.
  bool _onLoadCalled = false;
  
  // This will hold the stable initial state for the screen's lifetime.
  late Map<String, dynamic> _finalInitialState;
  
  // We need the screen JSON to determine the initial state.
  // We'll use a Future to handle the async loading.
  late final Future<Map<String, dynamic>> _screenJsonFuture;

  @override
  void initState() {
    super.initState();
    // Fetch the JSON once when the widget is first created.
    _screenJsonFuture = ref.read(screenJsonProvider(widget.screenId).future);
  }

  void _handleOnLoad(Map<String, dynamic> json) {
    // Guard against calling multiple times
    if (_onLoadCalled) return;

    final onLoadActions = json['on_load'] as List<dynamic>?;
    if (onLoadActions != null) {
      print("⚡ [SduiScreen] Found ${onLoadActions.length} onLoad actions. Triggering now.");
      // We can use the notifier directly since we have the stable initial state
      final notifier = ref.read(screenStateProvider(_finalInitialState).notifier);
      for (final action in onLoadActions) {
        notifier.handleAction(Map<String, dynamic>.from(action));
      }
      // Set the flag to true after dispatching actions.
      _onLoadCalled = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Instead of watching, we use a FutureBuilder with our pre-fetched future.
    return FutureBuilder<Map<String, dynamic>>(
      future: _screenJsonFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return Scaffold(body: Center(child: Text('Could not load screen: ${snapshot.error}')));
        }

        final json = snapshot.data!;
        
        // This is now safe because it's inside the builder, after the future has completed.
        // It's called on every rebuild, but the key logic is in how we use it.
        final dynamic untypedInitialState = json['initial_state'];
        final Map<String, dynamic> jsonInitialState =
            untypedInitialState == null ? {} : Map<String, dynamic>.from(untypedInitialState);

        // We only set _finalInitialState ONCE using a check.
        // This is the key to stabilizing the provider's family key.
        if (!_onLoadCalled) {
             _finalInitialState = {
                ...jsonInitialState,
                ...?widget.navigationState,
            };
        }
        
        // This can now be called safely, it will only run its logic once.
        // We use a post-frame callback to ensure the notifier is ready.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _handleOnLoad(json);
          }
        });

        // --- Bridge for Computed Values ---
        final total = ref.watch(transactionTotalProvider(_finalInitialState));
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            ref.read(screenStateProvider(_finalInitialState).notifier)
                .updateValue('totalAmount', total.toStringAsFixed(2));
          }
        });

        final appBarJson = json.containsKey('appBar') ? Map<String, dynamic>.from(json['appBar']) : null;
        final rootJson = Map<String, dynamic>.from(json['root']);

        return Scaffold(
          appBar: appBarJson != null
              ? SduiAppBar(json: appBarJson, initialState: _finalInitialState)
              : null,
          body: SingleChildScrollView(
            child: SduiWidgetBuilder(json: rootJson, initialState: _finalInitialState),
          ),
        );
      },
    );
  }
}