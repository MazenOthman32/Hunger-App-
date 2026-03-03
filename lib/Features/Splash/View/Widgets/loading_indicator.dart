import 'package:flutter/material.dart';
import 'package:widget_loading/widget_loading.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({
    super.key,
    this.dotsColor = Colors.white,
    this.loading = true,
    this.duration = const Duration(seconds: 3),
  });
  final Color dotsColor;
  final bool loading;
  final Duration duration;
  @override
  Widget build(BuildContext context) {
    return CircularWidgetLoading(
      dotColor: Colors.white,
      dotCount: 10,
      rollingFactor: 0.8,
      //  loading: loading,
      loadingDuration: Duration(seconds: 3),
      child: const SizedBox.expand(),
    );
  }
}
