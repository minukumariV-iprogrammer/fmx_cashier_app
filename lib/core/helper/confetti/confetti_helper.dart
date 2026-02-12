import 'dart:ui' as ui;

import 'package:confetti/confetti.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utils/asset_utils.dart';

abstract class ConfettiBaseScreen extends StatelessWidget {
  const ConfettiBaseScreen({super.key});

  /// Called when confetti closes
  void onConfettiClose(BuildContext context);

  /// Toggle coin confetti
  bool get isShowCoin => false;

  /// Toggle paper confetti
  bool get isShowConfetti => true;

  /// Show as overlay
  static OverlayEntry showRewardDialog({
    required BuildContext context,
    required ConfettiBaseScreen screen,
    VoidCallback? onComplete,
  }) {
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (_) => Center(
        child: _ConfettiOverlayWrapper(
          screen: screen,
          onClose: () {
            if (overlayEntry.mounted) {
             overlayEntry.remove();
            }
            onComplete?.call();
          },
        ),
      ),
    );

    Overlay.of(context, rootOverlay: true).insert(overlayEntry);
    return overlayEntry;
  }
}



class _ConfettiOverlayWrapper extends StatelessWidget {
  final ConfettiBaseScreen screen;
  final VoidCallback onClose;

  const _ConfettiOverlayWrapper({
    required this.screen,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) => _ConfettiOverlayScreen(
      screen: screen,
      onClose: onClose,
    );
}

class _ConfettiOverlayScreen extends StatefulWidget {
  final ConfettiBaseScreen screen;
  final VoidCallback onClose;

  const _ConfettiOverlayScreen({
    required this.screen,
    required this.onClose,
  });

  @override
  State<_ConfettiOverlayScreen> createState() => _ConfettiOverlayScreenState();
}

class _ConfettiOverlayScreenState extends State<_ConfettiOverlayScreen> {
  late ConfettiController _confettiController;
  ui.Image? _coinImage;

  @override
  void initState() {
    super.initState();
    if (widget.screen.isShowConfetti) {
      _confettiController = ConfettiController(duration: const Duration(seconds: 2));
      _confettiController.play();
      _loadCoinImage();
    }
    
    // Auto-dismiss after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        try {
          widget.screen.onConfettiClose(context);
          // Remove overlay first, then call onClose
          WidgetsBinding.instance.addPostFrameCallback((_) {
            widget.onClose();
          });
        } catch (e) {}
      }
    });
  }

  @override
  void dispose() {
    if (widget.screen.isShowConfetti) {
      _confettiController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              try {
                widget.screen.onConfettiClose(context);
                widget.onClose();
              } catch (e) {}
            },
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                color: Colors.black.withAlpha(76),
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          widget.screen,
          if (widget.screen.isShowConfetti)
            Align(
              alignment: Alignment.topLeft,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: true,
                numberOfParticles: 20,
                minBlastForce: 10,
                emissionFrequency: 0.20,
                gravity: 0.3,
                createParticlePath: _paperConfettiPath,
              ),
            ),
          if (widget.screen.isShowConfetti)
            Align(
              alignment: Alignment.topRight,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: true,
                numberOfParticles: 20,
                minBlastForce: 10,
                emissionFrequency: 0.20,
                gravity: 0.3,
                createParticlePath: _paperConfettiPath,
              ),
            ),
        ],
      ),
    );

  Future<void> _loadCoinImage() async {
    final byteData = await rootBundle.load(AppIcons.earnedCash);
    final codec = await ui.instantiateImageCodec(byteData.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    setState(() => _coinImage = frame.image);
  }

  Path _paperConfettiPath(Size size) => Path()..addRect(const Rect.fromLTWH(0, 0, 7, 10));

  Path _coinConfettiPath(Size size) => Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 10));
}

