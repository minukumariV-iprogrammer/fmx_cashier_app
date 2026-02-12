import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/wheel_item_entity.dart';
class FortuneWheelWidget extends StatefulWidget {
  final List<WheelItemEntity> items;
  final VoidCallback onSpinStart;
  final Function(WheelItemEntity selectedItem, int index) onSpinEnd;
  final int? winnerIndexFromBloc;

  const FortuneWheelWidget({
    required this.items, required this.onSpinStart, required this.onSpinEnd, super.key,
    this.winnerIndexFromBloc,
  });

  @override
  State<FortuneWheelWidget> createState() => _FortuneWheelWidgetState();
}

class _FortuneWheelWidgetState extends State<FortuneWheelWidget> {
  final StreamController<int> _selected = StreamController<int>();
  int? _currentWinnerIndex;
  bool _isSpinning = false;

  @override
  void didUpdateWidget(covariant FortuneWheelWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.winnerIndexFromBloc != null &&
        widget.winnerIndexFromBloc != _currentWinnerIndex &&
        !_isSpinning) {
      _currentWinnerIndex = widget.winnerIndexFromBloc;
      if (_currentWinnerIndex! < widget.items.length) {
        _isSpinning = true;
        _selected.add(_currentWinnerIndex!);
      }
    }
  }

  @override
  void dispose() {
    _selected.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const Center(child: Text("No items for the wheel."));
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final wheelDiameter = math.min(screenWidth, screenHeight) * 0.85;
    final wheelPadding = wheelDiameter * 0.05;
    final indicatorBaseSize = wheelDiameter * 0.20;
    final indicatorTriangleWidth = indicatorBaseSize * 0.25;
    final indicatorTriangleHeight = indicatorBaseSize * 0.30;
    final centerPieceDiameter = indicatorBaseSize;
    final innerCirclePadding = centerPieceDiameter * 0.12;
    final innerAmberCircleDiameter = centerPieceDiameter - (innerCirclePadding * 2);
    final imagePadding = innerAmberCircleDiameter * 0.13;

    return AbsorbPointer(
      absorbing: _isSpinning,
      child: GestureDetector(
        onTap: () {
          if (!_isSpinning && widget.winnerIndexFromBloc == null) {
            widget.onSpinStart();
          }
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: wheelDiameter,
              height: wheelDiameter,
              padding: EdgeInsets.all(wheelPadding),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [AppTheme.wheelBorderOne,AppTheme.wheelBorderTwo,AppTheme.wheelBorderOne],
                ),
              ),
              child: FortuneWheel(
                selected: _selected.stream,
                animateFirst: false,
                rotationCount: 5000,
                hapticImpact: HapticImpact.heavy,
                alignment: Alignment.bottomCenter,
                items: [
                  for (var i = 0; i < widget.items.length; i++)
                    FortuneItem(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: wheelDiameter * 0.02),
                        child: Text(
                          widget.items[i].value.toString(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      style: FortuneItemStyle(
                        color: widget.items[i].color,
                        textAlign: TextAlign.center,
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleLarge!
                            .copyWith(
                            color: AppTheme.textPrimaryColor,
                            fontSize: 38,
                            fontFamily: GoogleFonts.risque().fontFamily,
                            fontWeight: FontWeight.w400),
                        borderColor: Colors.transparent,
                      ),
                    ),
                ],
                onAnimationEnd: () {
                  setState(() {
                    _isSpinning = false;
                  });
                  if (_currentWinnerIndex != null &&
                      _currentWinnerIndex! < widget.items.length) {
                    widget.onSpinEnd(
                        widget.items[_currentWinnerIndex!], _currentWinnerIndex!);
                  }
                  _currentWinnerIndex = null;
                },
                indicators: <FortuneIndicator>[
                  FortuneIndicator(
                    child: SizedBox(
                      width: indicatorBaseSize,
                      height: indicatorBaseSize + indicatorTriangleHeight - (indicatorTriangleHeight / 6),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Image.asset(
                              'assets/images/triangle.webp',
                              width: indicatorTriangleWidth,
                              height: indicatorTriangleHeight,
                            ),
                          ),
                          Positioned(
                            top: 0,
                            child: Container(
                              width: centerPieceDiameter,
                              height: centerPieceDiameter,
                              decoration: const BoxDecoration(
                                color: Colors.white, // Center piece background
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(innerCirclePadding),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.amber, // Inner circle color
                                    shape: BoxShape.circle,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(imagePadding),
                                    child: Image.asset(
                                      'assets/images/mx_text.webp',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}