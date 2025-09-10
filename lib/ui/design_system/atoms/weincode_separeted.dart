import 'package:flutter/material.dart';
import 'package:flutter_performance/ui/design_system/foundations/sizes.dart';

class WeincodeSepareted extends StatelessWidget {
  final double nSepareted;
  const WeincodeSepareted({Key? key, required this.nSepareted})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: nSepareted * WeincodeSizesFoundation.baseSepareted);
  }
}
