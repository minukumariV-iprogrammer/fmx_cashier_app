import 'dart:math';

import 'package:flutter/material.dart';

import '../../utils/asset_utils.dart';

class CoinBlastOverlay extends StatefulWidget {
  final VoidCallback onClose;

  const CoinBlastOverlay({required this.onClose, super.key});

  @override
  State<CoinBlastOverlay> createState() => _CoinBlastOverlayState();
}

class _CoinBlastOverlayState extends State<CoinBlastOverlay> with TickerProviderStateMixin {
  late final List<AnimationController> _controllers = [];
  late final List<Animation<Offset>> _animations = [];
  late final List<double> _rotations = [];

  final int coinCount = 20;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    for (var i = 0; i < coinCount; i++) {
      final controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 1500 + _random.nextInt(1000)),
      );

      final dx = (_random.nextDouble() * 2) - 1; // Range -1 to 1
      final dy = -1.5 - _random.nextDouble(); // Upward

      final animation = Tween<Offset>(
        begin: const Offset(0, 0),
        end: Offset(dx, dy),
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

      _controllers.add(controller);
      _animations.add(animation);
      _rotations.add(_random.nextDouble() * pi);

      controller.forward();
    }

    // Future.delayed(const Duration(seconds: 2), () {
    //   widget.onClose();
    // });
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Tap outside to close
          GestureDetector(
            onTap: widget.onClose,
            child: Container(
              color: Colors.black.withValues(alpha:0.6),
            ),
          ),

          // Coin animations
          ...List.generate(coinCount, (index) {
            final left = _random.nextDouble() * MediaQuery.of(context).size.width;
            return AnimatedBuilder(
              animation: _controllers[index],
              builder: (_, a) {
                final offset = _animations[index].value;
                final rotation = _rotations[index] * _controllers[index].value;

                return Positioned(
                  bottom: 60,
                  left: left,
                  child: Transform.translate(
                    offset: Offset(offset.dx * 100, offset.dy * 300),
                    child: Transform.rotate(
                      angle: rotation,
                      child: Image.asset(
                        AppIcons.earnedCash,
                        height: 30,
                        width: 30,
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
}
