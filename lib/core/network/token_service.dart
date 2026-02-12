import 'package:flutter/foundation.dart'; // For kDebugMode, used for conditional printing.
import 'package:flutter_secure_storage/flutter_secure_storage.dart'; // For securely storing tokens.

import '../constants/shared_preference_keys.dart'; // For accessing shared preference key constants.

/// Service responsible for managing authentication tokens (access and refresh)
/// and user status related to being a new user.
///
/// This service uses [FlutterSecureStorage] to securely store and retrieve
/// sensitive data like tokens.
class TokenService {
  /// Instance of [FlutterSecureStorage] used for secure data persistence.
  final FlutterSecureStorage _secureStorage;

  /// Creates a [TokenService].
  ///
  /// Requires a [FlutterSecureStorage] instance.
  TokenService(this._secureStorage);

  /// Retrieves the stored access token.
  ///
  /// Returns the access token as a [String], or `null` if no token is found
  /// or if an error occurs during retrieval.
  Future<String?> getAccessToken() async =>
      await _secureStorage.read(key: SharedPreferenceKeys.accessTokenKey);

  /// Retrieves the stored refresh token.
  ///
  /// Returns the refresh token as a [String], or `null` if no token is found
  /// or if an error occurs during retrieval.
  Future<String?> getRefreshToken() async =>
      await _secureStorage.read(key: SharedPreferenceKeys.refreshTokenKey);

  /// Stores the access token and optionally the refresh token securely.
  ///
  /// - [accessToken]: The access token to store.
  /// - [refreshToken]: The refresh token to store (optional).
  ///
  /// Prints a confirmation message in debug mode after storing.
  Future<void> setTokens(
      {required String accessToken, String? refreshToken}) async {
    await _secureStorage.write(key: SharedPreferenceKeys.accessTokenKey, value: accessToken);
    if (refreshToken != null) {
      await _secureStorage.write(key: SharedPreferenceKeys.refreshTokenKey, value: refreshToken);
    }
    // Conditional logging for development purposes.
    if (kDebugMode) {
      print("TokenService: Tokens stored securely.");
    }
  }

  /// Clears (deletes) both the access and refresh tokens from secure storage.
  ///
  /// Prints a confirmation message in debug mode after clearing.
  Future<void> clearTokens() async {
    await _secureStorage.delete(key: SharedPreferenceKeys.accessTokenKey);
    await _secureStorage.delete(key: SharedPreferenceKeys.refreshTokenKey);
    // Conditional logging for development purposes.
    if (kDebugMode) {
      print("TokenService: Tokens cleared from secure storage.");
    }
  }

  /// Checks if valid tokens (specifically, an access token) exist in secure storage.
  ///
  /// Returns `true` if an access token is found, `false` otherwise.
  Future<bool> hasValidTokens() async {
    final accessToken = await getAccessToken();
    return accessToken != null;
  }

  /// Retrieves the stored status indicating if the user is new.
  ///
  /// The status is stored as a string ('true' or 'false').
  /// Returns the status string, or `null` if not found.
  Future<String?> getNewUserStatus() async =>
      await _secureStorage.read(key: SharedPreferenceKeys.newUserKey);

  /// Sets the user's "new user" status and a related "city added" status in secure storage.
  ///
  /// - [newUser]: A boolean indicating if the user is new. This will be stored as 'true' or 'false'.
  ///
  /// When a user is marked as new (`newUser == true`):
  /// - `SharedPreferenceKeys.newUserKey` is set to 'true'.
  /// - `SharedPreferenceKeys.cityAdded` is set to 'false'.
  /// Otherwise:
  /// - `SharedPreferenceKeys.newUserKey` is set to 'false'.
  /// - `SharedPreferenceKeys.cityAdded` is set to 'true'.
  ///
  /// Prints a confirmation message in debug mode after storing.
  Future<void> setNewUserStatus({required bool newUser}) async {
    await _secureStorage.write(key: SharedPreferenceKeys.newUserKey, value: newUser ? 'true' : 'false');
    // Conditional logging for development purposes.
    if (kDebugMode) {
      print("UserType {newUser: $newUser} stored securely.");
    }
  }
}