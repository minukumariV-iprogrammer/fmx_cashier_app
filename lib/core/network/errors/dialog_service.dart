import 'package:flutter/material.dart';

class DialogService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // A flag to check if a dialog is already active.
  bool _isDialogVisible = false;

  Future<void> showTimeoutDialog({required VoidCallback onRetry}) {
    final context = navigatorKey.currentContext;

    // 1. Check if a dialog is already visible or if context is null.
    if (_isDialogVisible || context == null) {
      return Future.value();
    }

    // 2. Set the flag to true.
    _isDialogVisible = true;

    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => AlertDialog(
          title: const Text('Connection Timeout'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Something went wrong.'),
                Text('Please check your connection and try again.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Retry'),
              onPressed: () {
                Navigator.of(context).pop(); // Dismiss the dialog
                onRetry();
              },
            ),
          ],
        ),
      // 3. Use whenComplete to reset the flag, regardless of how the dialog is closed.
    ).whenComplete(() => _isDialogVisible = false);
  }
}