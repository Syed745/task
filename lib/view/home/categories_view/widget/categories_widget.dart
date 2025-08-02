import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoriesWidget extends StatelessWidget {
  final String? imageUrl;
  final String productName;

  const CategoriesWidget({super.key, this.imageUrl, required this.productName});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background image
          imageUrl != null
              ? Image.network(
                  imageUrl!,
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  'assets/image.png',
                  width: 150,
                  height: 150,
                  // color: Colors.grey[300],
                ),

          // Overlay text
          Container(
            width: 150,
            height: 140,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(7).r,
            ),
            child: Text(
              productName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
