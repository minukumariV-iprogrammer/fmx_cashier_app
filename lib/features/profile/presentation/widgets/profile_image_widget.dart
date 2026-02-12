import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileImageWidget extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onEdit;
  const ProfileImageWidget({required this.imageUrl, required this.onEdit, super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
      width: 90.w,
      height: 90.h,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: NetworkImage(imageUrl),
            backgroundColor: Colors.grey.shade300,
          ),
          Positioned(
            right: 4,
            bottom: 4,
            child: GestureDetector(
              onTap: onEdit,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 3)]),
                child: const Icon(Icons.edit, color: Colors.black, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
}
