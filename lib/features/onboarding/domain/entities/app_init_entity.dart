import 'package:equatable/equatable.dart';

class AppInitEntity extends Equatable {
  final String status;
  final String appVersion;
  final String termAndConditionsUrl;


  const AppInitEntity({
    required this.status,
    required this.appVersion,
    required this.termAndConditionsUrl,
  });

  @override
  List<Object?> get props => [
    status,
    appVersion,
    termAndConditionsUrl,
  ];
}
