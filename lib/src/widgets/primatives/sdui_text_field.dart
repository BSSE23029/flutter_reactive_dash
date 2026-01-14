import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// FIX: Corrected relative import path.
import '../../providers/screen_state_provider.dart';

// FIX: Converted to ConsumerStatefulWidget to manage a TextEditingController.
// This is essential for the text field to correctly display initial state
// and update when the state is cleared externally (e.g., after submission).
class SduiTextField extends ConsumerStatefulWidget {
  final Map<String, dynamic> props;
  final Map<String, dynamic> initialState;

  const SduiTextField({Key? key, required this.props, required this.initialState}) : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    return SduiTextField(props: props, initialState: initialState);
  }

  @override
  ConsumerState<SduiTextField> createState() => _SduiTextFieldState();
}

class _SduiTextFieldState extends ConsumerState<SduiTextField> {
  late final TextEditingController _controller;
  late final String _stateKey;

  @override
  void initState() {
    super.initState();
    _stateKey = widget.props['state_key'] as String;
    
    // Initialize the controller with the value from the central state.
    final initialValue = ref.read(screenStateProvider(widget.initialState)).values[_stateKey] ?? '';
    _controller = TextEditingController(text: initialValue.toString());
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(screenStateProvider(widget.initialState).notifier);

    // Listen for external state changes (like CLEAR_STATE action) and update the controller.
    ref.listen(
      screenStateProvider(widget.initialState).select((state) => state.values[_stateKey]),
      (previous, next) {
        final stateValue = next?.toString() ?? '';
        // Only update the controller if the text is different, to avoid cursor jumps.
        if (_controller.text != stateValue) {
          _controller.text = stateValue;
        }
      }
    );

    return TextFormField(
      controller: _controller,
      decoration: InputDecoration(
        labelText: widget.props['label'],
        border: const OutlineInputBorder(),
      ),
      keyboardType: (widget.props['keyboard_type'] == 'number')
          ? TextInputType.number
          : TextInputType.text,
      onChanged: (value) {
        // Update the central state on every change.
        notifier.updateValue(_stateKey, value);
      },
    );
  }
}