import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart' show AppTheme;
import '../enums/request_status.dart';


extension RequestStatusExtension on RequestStatus {
  /// Convert enum to API string
  String get value {
    switch (this) {
      case RequestStatus.pending:
        return 'pending';
      case RequestStatus.active:
        return 'active';
      case RequestStatus.inDraft:
        return 'inDraft';
      case RequestStatus.inactive:
        return 'inactive';
      case RequestStatus.declined:
        return 'declined';
      case RequestStatus.unknown:
        return '';
    }
  }

  /// Convert API string to enum
  static RequestStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return RequestStatus.pending;
      case 'active':
        return RequestStatus.active;
      case 'in draft':
        return RequestStatus.inDraft;
      case 'inactive':
        return RequestStatus.inactive;
      case 'declined':
        return RequestStatus.declined;
      case 'unknown':
        return RequestStatus.unknown;
      default:
        return RequestStatus.unknown;
    }
  }
  Color get textColor{
    switch (this){
      case RequestStatus.pending:
        return AppTheme.colorB76E00;
      case RequestStatus.active:
        return AppTheme.color006C9C;
      case RequestStatus.inDraft:
        return AppTheme.colorB76E00;
      case RequestStatus.inactive:
        return AppTheme.color1C252E;
      case RequestStatus.declined:
        return AppTheme.colorB71D18;
      case RequestStatus.unknown:
        return Colors.transparent;
    }
  }
  Color get bgColor{
    switch (this){
      case RequestStatus.pending:
        return AppTheme.colorFFAB00.withAlpha(41);
      case RequestStatus.active:
        return AppTheme.color00B8D9.withAlpha(41);
      case RequestStatus.inDraft:
        return AppTheme.colorFFAB00.withAlpha(20);
      case RequestStatus.inactive:
        return AppTheme.color919EAB.withAlpha(61);
      case RequestStatus.declined:
        return AppTheme.colorB71D18.withAlpha(21);
      case RequestStatus.unknown:
        return Colors.transparent;
    }
  }
}

String getProfileText(String status) {
  switch (status.toLowerCase()) {
    case "pending":
      return 'Update Profile';
    case "active":
      return 'View Profile';
    case "inDraft":
      return 'Update Profile';
    case "Inactive":
      return 'Review Profile';
    case "declined":
      return 'Review Profile';
    default:
      return '';
  }
}

String getStatusText(String status) {
  switch (status.toLowerCase()) {
    case "pending":
      return 'Pending';
    case "active":
      return 'Active';
    case "in draft":
      return 'In Draft';
    case "inactive":
      return 'Inactive';
    case "declined":
      return 'Declined';
    default:
      return '';
  }
}
