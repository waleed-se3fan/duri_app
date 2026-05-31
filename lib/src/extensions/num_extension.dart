import 'package:flutter/material.dart';

extension NumExtension on num {
  // SizedBox generators
  Widget get kH => SizedBox(height: toDouble());
  Widget get kW => SizedBox(width: toDouble());

  // BorderRadius helpers
  BorderRadius get radius => BorderRadius.circular(toDouble());

  // Duration helpers
  // Note: `ms` is intentionally omitted — use flutter_animate's NumDurationExtensions.ms instead.
  Duration get seconds => Duration(seconds: toInt());
  Duration get milliseconds => Duration(milliseconds: toInt());
}
