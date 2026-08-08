import 'package:flutter/material.dart';
import '../utils/view_state.dart';

class StateHandler extends StatelessWidget {
  final ViewStatus status;
  final String? errorMessage;
  final Widget child;
  final VoidCallback? onRetry;
  final String emptyMessage;

  const StateHandler({
    super.key,
    required this.status,
    required this.child,
    this.errorMessage,
    this.onRetry,
    this.emptyMessage = 'Nothing here yet.',
  });

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case ViewStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case ViewStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
                const SizedBox(height: 12),
                Text(errorMessage ?? 'Something went wrong.', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                if (onRetry != null)
                  ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
              ],
            ),
          ),
        );
      case ViewStatus.empty:
        return Center(child: Text(emptyMessage));
      case ViewStatus.noInternet:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off, size: 48),
              const SizedBox(height: 12),
              const Text('No internet connection.'),
              if (onRetry != null)
                TextButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ),
        );
      case ViewStatus.loaded:
        return child;
    }
  }
}