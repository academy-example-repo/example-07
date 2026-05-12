import 'package:flutter/material.dart';

import 'gallery_image_card.dart';

class GalleryGrid extends StatelessWidget {
  const GalleryGrid({super.key, required this.imageUrls});

  final List<String> imageUrls;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          return GalleryImageCard(imageUrl: imageUrls[index]);
        },
      ),
    );
  }
}
