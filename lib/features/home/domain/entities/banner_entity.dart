import 'package:equatable/equatable.dart';

class BannerEntity extends Equatable{
  final String bannerImageUrl;

  const BannerEntity({
    required this.bannerImageUrl,
  });
  @override
  List<Object?> get props => [bannerImageUrl];

}