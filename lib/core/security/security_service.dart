import 'dart:io';

import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:logger/logger.dart';

import '../../config/flavor_config.dart';

/// Centralized security service for device integrity checks.
///
/// Handles:
/// - Root/jailbreak detection
/// - Developer mode detection
/// - Runtime integrity checks
/// - Production security enforcement
class SecurityService {
  SecurityService._();

  static final SecurityService _instance = SecurityService._();
  static SecurityService get instance => _instance;

  final Logger _logger = Logger();

  bool _isDeviceCompromised = false;
  bool _isInitialized = false;

  /// Whether the device is compromised (rooted/jailbroken).
  bool get isDeviceCompromised => _isDeviceCompromised;

  /// Whether security checks have been initialized.
  bool get isInitialized => _isInitialized;

  /// Initialize security checks.
  ///
  /// Should be called at app startup before any sensitive operations.
  /// In production, this will hard-fail if device is compromised.
  Future<bool> initialize() async {
    if (_isInitialized) {
      return !_isDeviceCompromised;
    }

    try {
      final isJailbroken = await FlutterJailbreakDetection.jailbroken;
      final isDeveloperMode = await FlutterJailbreakDetection.developerMode;

      _isDeviceCompromised = isJailbroken || isDeveloperMode;

      if (_isDeviceCompromised) {
        _logger.e(
          'Device security check failed: '
          'jailbroken=$isJailbroken, developerMode=$isDeveloperMode',
        );

        // In production, hard-fail on compromised devices
        if (FlavorConfig.isProduction() || FlavorConfig.isStaging()) {
          _logger.e(
            'Production/Staging build detected on compromised device. '
            'App will not function for security reasons.',
          );
          // The UI layer should handle showing error and preventing app usage
        } else {
          // In dev, log warning but allow
          _logger.w(
            'Development build on compromised device. '
            'This is allowed but not recommended.',
          );
        }
      } else {
        _logger.i('Device security check passed.');
      }

      _isInitialized = true;
      return !_isDeviceCompromised;
    } catch (e) {
      _logger.e('Error during security initialization: $e');
      // On error, be conservative: assume compromised in production
      if (FlavorConfig.isProduction() || FlavorConfig.isStaging()) {
        _isDeviceCompromised = true;
        _isInitialized = true;
        return false;
      }
      _isInitialized = true;
      return true; // Allow in dev on error
    }
  }

  /// Check if device is safe for sensitive operations.
  ///
  /// Returns false if device is compromised and we're in production/staging.
  bool isSafeForSensitiveOperations() {
    if (!_isInitialized) {
      _logger.w(
        'Security service not initialized. '
        'Call initialize() first.',
      );
      // In production, fail-safe: assume unsafe if not initialized
      return !(FlavorConfig.isProduction() || FlavorConfig.isStaging());
    }

    if (_isDeviceCompromised) {
      // In production/staging, block sensitive operations
      if (FlavorConfig.isProduction() || FlavorConfig.isStaging()) {
        return false;
      }
      // In dev, allow but log
      _logger.w('Sensitive operation on compromised device (dev mode).');
      return true;
    }

    return true;
  }

  /// Get a human-readable message about device security status.
  String getSecurityStatusMessage() {
    if (!_isInitialized) {
      return 'Security check not completed.';
    }

    if (_isDeviceCompromised) {
      if (Platform.isAndroid) {
        return 'This device appears to be rooted or in developer mode. '
            'For security reasons, FaydaMX cannot run on compromised devices.';
      } else {
        return 'This device appears to be jailbroken or in developer mode. '
            'For security reasons, FaydaMX cannot run on compromised devices.';
      }
    }

    return 'Device security check passed.';
  }

  /// Force re-check device security (useful for runtime checks).
  Future<bool> recheckDeviceSecurity() async {
    _isInitialized = false;
    return await initialize();
  }
}

