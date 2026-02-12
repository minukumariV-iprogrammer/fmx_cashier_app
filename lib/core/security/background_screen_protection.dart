import 'package:flutter/material.dart';

/// Widget that provides background screen protection.
///
/// When the app goes to background (inactive/paused state), this widget
/// shows a secure overlay to prevent sensitive information from being
/// visible in the app switcher/multitasking view.
///
/// Works on both iOS and Android.
class BackgroundScreenProtection extends StatefulWidget {
  /// The child widget to protect.
  final Widget child;

  /// Optional custom overlay widget to show when app is in background.
  /// If not provided, a default blank screen is shown.
  final Widget? overlay;

  const BackgroundScreenProtection({
    super.key,
    required this.child,
    this.overlay,
  });

  @override
  State<BackgroundScreenProtection> createState() =>
      _BackgroundScreenProtectionState();
}

class _BackgroundScreenProtectionState
    extends State<BackgroundScreenProtection> with WidgetsBindingObserver {
  bool _isInBackground = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Show overlay when app goes to background (inactive or paused)
    // Hide overlay when app comes back to foreground (resumed)
    final shouldShowOverlay = state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden;

    if (mounted) {
      setState(() {
        _isInBackground = shouldShowOverlay;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topLeft, // Use non-directional alignment to avoid requiring Directionality
      children: [
        // The actual app content
        widget.child,

        // Security overlay shown when app is in background
        if (_isInBackground) _buildSecurityOverlay(),
      ],
    );
  }

  Widget _buildSecurityOverlay() {
    // Use custom overlay if provided, otherwise use default
    if (widget.overlay != null) {
      return Positioned.fill(child: widget.overlay!);
    }

    // Default secure overlay - blank screen with app background color
    return Positioned.fill(
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: const SizedBox.shrink(),
      ),
    );
  }
}

