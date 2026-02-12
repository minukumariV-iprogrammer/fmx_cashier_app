import 'dart:convert';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart';

/// Service for handling AES-GCM encryption and decryption
/// Compatible with the backend encryption format
class EncryptionService {
  static const String _defaultKeyHex = '48e6fb53e592405520b1f34f55ae0e8189bff1e83295bf6f27fe0c8239506b91';
  
  late final Key _key;
  
  EncryptionService({String? encryptionKey}) {
    final keyHex = encryptionKey ?? _defaultKeyHex;
    // Remove '0x' prefix if present
    final cleanKeyHex = keyHex.startsWith('0x') ? keyHex.substring(2) : keyHex;
    final keyBytes = _hexToBytes(cleanKeyHex);
    _key = Key(keyBytes);
  }
  
  /// Convert hex string to Uint8List
  Uint8List _hexToBytes(String hex) {
    final bytes = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
    }
    return Uint8List.fromList(bytes);
  }
  
  /// Convert Uint8List to base64 string
  String _base64Encode(Uint8List bytes) => base64Encode(bytes);
  
  /// Convert base64 string to Uint8List
  Uint8List _base64Decode(String str) => base64Decode(str);
  
  /// Encrypts a UTF-8 string with AES-256-GCM
  /// @returns iv:ciphertext:tag all in base64, joined with colons
  String encrypt(String text) {
    try {
      // Generate a fresh 12-byte IV
      final iv = IV.fromSecureRandom(12);
      
      // Create encrypter with AES-GCM
      final encrypter = Encrypter(AES(_key, mode: AESMode.gcm));
      
      // Encrypt the text
      final encrypted = encrypter.encrypt(text, iv: iv);
      
      // For GCM mode, the encrypted data includes the tag at the end
      // We need to extract the ciphertext and tag separately
      final encryptedBytes = encrypted.bytes;
      
      // GCM tag is always 16 bytes at the end
      const tagLength = 16;
      final ciphertext = encryptedBytes.sublist(0, encryptedBytes.length - tagLength);
      final tag = encryptedBytes.sublist(encryptedBytes.length - tagLength);
      
      // Return iv:ciphertext:tag in base64 format
      return '${_base64Encode(iv.bytes)}:${_base64Encode(ciphertext)}:${_base64Encode(tag)}';
    } catch (e) {
      throw EncryptionException('Failed to encrypt data: $e');
    }
  }
  
  /// Decrypts a string produced by encrypt()
  /// @param payload "iv:ciphertext:tag" (all base64)
  String decrypt(String payload) {
    try {
      final parts = payload.split(':');
      if (parts.length != 3) {
        throw EncryptionException('Invalid encrypted payload format');
      }
      
      final ivBytes = _base64Decode(parts[0]);
      final ciphertext = _base64Decode(parts[1]);
      final tag = _base64Decode(parts[2]);
      
      // Create IV and combine ciphertext with tag
      final iv = IV(ivBytes);
      
      // Combine ciphertext and tag for the encrypted data
      final combinedData = Uint8List.fromList([...ciphertext, ...tag]);
      final encrypted = Encrypted(combinedData);
      
      // Create encrypter and decrypt
      final encrypter = Encrypter(AES(_key, mode: AESMode.gcm));
      final decrypted = encrypter.decrypt(encrypted, iv: iv);
      
      return decrypted;
    } catch (e) {
      throw EncryptionException('Failed to decrypt data: $e');
    }
  }
  
  /// Encrypts a JSON object
  String encryptJson(Map<String, dynamic> json) {
    final jsonString = jsonEncode(json);
    return encrypt(jsonString);
  }
  
  /// Decrypts and parses a JSON object
  Map<String, dynamic> decryptJson(String encryptedPayload) {
    final decryptedString = decrypt(encryptedPayload);
    final decoded = jsonDecode(decryptedString);
    
    // Handle case where decrypted data is a list (like cities API)
    if (decoded is List) {
      return {'data': decoded};
    }
    
    // Handle case where decrypted data is already a map
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    
    throw EncryptionException('Decrypted data is neither a Map nor a List');
  }
}

/// Exception thrown when encryption/decryption fails
class EncryptionException implements Exception {
  final String message;
  
  EncryptionException(this.message);
  
  @override
  String toString() => 'EncryptionException: $message';
}
