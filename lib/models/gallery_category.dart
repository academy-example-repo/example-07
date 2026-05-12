import 'package:flutter/material.dart';

enum GalleryCategory {
  camping(
    label: '캠핑 갤러리',
    icon: Icons.forest,
    imageUrls: [
      'https://images.unsplash.com/photo-1504280390367-361c6d9f38f4?w=400',
      'https://images.unsplash.com/photo-1487730116645-74489c95b41b?w=400',
      'https://images.unsplash.com/photo-1510312305653-8ed496efae75?w=400',
      'https://images.unsplash.com/photo-1517824806704-9040b037703b?w=400',
      'https://images.unsplash.com/photo-1478131143263-fc31ea032154?w=400',
      'https://images.unsplash.com/photo-1532339142463-fd0a8979791a?w=400',
    ],
  ),
  travel(
    label: '여행 갤러리',
    icon: Icons.flight,
    imageUrls: [
      'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=400',
      'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=400',
      'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400',
      'https://images.unsplash.com/photo-1530789253388-582c481c54b0?w=400',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400',
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=400',
    ],
  );

  const GalleryCategory({
    required this.label,
    required this.icon,
    required this.imageUrls,
  });

  final String label;
  final IconData icon;
  final List<String> imageUrls;
}
