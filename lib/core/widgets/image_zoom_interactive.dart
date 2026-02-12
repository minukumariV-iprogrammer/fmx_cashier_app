import 'package:flutter/material.dart';

class ImageViewerScreen extends StatelessWidget {
  final String imageUrl;

  const ImageViewerScreen({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    appBar: AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.black,
      actions: [
        IconButton(
          icon: const Icon(Icons.close, color: Colors.white, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    ),
    body: SafeArea(
      child: Stack(
        children: [
          Center(
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 5,
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),

          // Positioned(
          //   top: 12,
          //   right: 12,
          //   child: IconButton(
          //     icon: const Icon(
          //       Icons.close,
          //       color: Colors.white,
          //       size: 28,
          //     ),
          //     onPressed: () => Navigator.pop(context),
          //   ),
          // ),
        ],
      ),
    ),
  );
}
