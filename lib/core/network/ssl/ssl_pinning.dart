import 'dart:io';

import 'package:flutter/services.dart' show rootBundle, ByteData;
import 'package:logger/logger.dart';
class SslPinning {
  SslPinning._();

  static const String _amazonRootCertPath = 'assets/certificates/faydamx.pem';

  /// Loads the SecurityContext with the pinned Amazon Root CA.
  ///
  /// This context forces the app to TRUST ONLY certificates signed by
  /// the Amazon Root CA. This handles ACM rotation automatically because
  /// the new certs will still be signed by this same Root.
  static Future<SecurityContext?> getSecurityContext(Logger logger) async {
    try {
      // 1. Load the Amazon Root CA from assets
      final ByteData sslCert = await rootBundle.load(_amazonRootCertPath);

      // 2. Create a SecurityContext that does NOT trust the system store
      // 'withTrustedRoots: false' means we ignore the OS certificates (like user installed proxies)
      // and ONLY trust what we add below.
      SecurityContext securityContext =
      SecurityContext(withTrustedRoots: false);

      // 3. Add the Amazon Root CA
      securityContext.setTrustedCertificatesBytes(sslCert.buffer.asUint8List());

      logger.i(
          "🔐 SSL Pinning: Security Context initialized with Amazon Root CA.");
      return securityContext;
    } catch (e) {
      logger.f(
          "⛔ SSL Pinning Critical Error: Could not load certificate at $_amazonRootCertPath. \nDetails: $e");
      // Critical: If the cert is missing, we rethrow to stop the app from using an insecure connection.
      rethrow;
    }
  }
}