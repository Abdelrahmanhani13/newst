import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildNewsCardShimmer() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      period: const Duration(milliseconds: 1500),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // News Image Placeholder
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: 80,
              width: 120,
              color: Colors.white, // This will be shimmered
            ),
          ),
          const SizedBox(width: 12),

          // Content Placeholder
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title lines
                Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 16,
                  width: 80,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(height: 12),

                // Author + Date Row
                Row(
                  children: [
                    // Avatar
                    const CircleAvatar(radius: 10, backgroundColor: Colors.white),
                    const SizedBox(width: 8),

                    // Author name
                    Expanded(
                      child: Container(
                        height: 13,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Date
                    Container(
                      height: 12,
                      width: 70,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
