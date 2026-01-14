import 'package:flutter/material.dart';

class SduiSpacer extends StatelessWidget {
  final double height;

  const SduiSpacer({Key? key, required this.height}) : super(key: key);

  static Widget fromJson(
      BuildContext context, Map<String, dynamic> props, Map<String, dynamic> initialState) {
    return SduiSpacer(
      height: (props['height'] as num? ?? 0.0).toDouble(),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}