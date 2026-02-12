import 'package:flutter/material.dart';

class CustomScrollingView extends StatefulWidget {
  final List<Widget> children;
  final double scrollSpeed;

  final Duration pauseDuration;

  const CustomScrollingView({
    required this.children, super.key,
    this.scrollSpeed = 50.0,
    this.pauseDuration = const Duration(seconds: 2),
  });

  @override
  State<CustomScrollingView> createState() => _CustomScrollingViewState();
}

class _CustomScrollingViewState extends State<CustomScrollingView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _startScrolling();
      }
    });
  }

  void _startScrolling() async {
    while (mounted) {
      await Future.delayed(widget.pauseDuration);
      if (!mounted || !_scrollController.hasClients) break;
      final maxScroll = _scrollController.position.maxScrollExtent;
      if (maxScroll <= 0) {
        await Future.delayed(const Duration(seconds: 1));
        continue; // Restart the loop
      }

      final scrollDuration = Duration(
        milliseconds: (maxScroll / widget.scrollSpeed * 1000).round(),
      );
      await _scrollController.animateTo(
        maxScroll,
        duration: scrollDuration,
        curve: Curves.linear,
      );

      if (!mounted) break;
      await Future.delayed(widget.pauseDuration);

      if (!mounted) break;
      _scrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    controller: _scrollController,
    scrollDirection: Axis.horizontal,
    physics: const NeverScrollableScrollPhysics(),
    child: Row(
      children: widget.children,
    ),
  );
}