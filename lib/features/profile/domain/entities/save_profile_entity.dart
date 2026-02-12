import 'package:equatable/equatable.dart';

class SaveProfileEntity extends Equatable{
  final String savedMessage;
  final bool isWelcomeBonusGiven;
  final num welcomeBonusCoinsGiven;

  const SaveProfileEntity({
    required this.savedMessage,
    required this.isWelcomeBonusGiven,
    required this.welcomeBonusCoinsGiven,
  });

  @override
  List<Object?> get props => [savedMessage, isWelcomeBonusGiven, welcomeBonusCoinsGiven];
}