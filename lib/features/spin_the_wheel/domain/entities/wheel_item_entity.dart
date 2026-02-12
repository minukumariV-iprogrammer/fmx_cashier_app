import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class WheelItemEntity extends Equatable {
  final num value;
  final Color color;
  final num probability;

  const WheelItemEntity({
    required this.color,
    this.value = 0,
    this.probability = 0.0,
  });

  @override
  List<Object?> get props => [value, color, probability];
}