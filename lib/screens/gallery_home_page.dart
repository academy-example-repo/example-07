import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/gallery_provider.dart';
import '../widgets/category_tab_bar.dart';
import '../widgets/gallery_grid.dart';

class GalleryHomePage extends ConsumerWidget {
  const GalleryHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('갤러리 앱'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(48),
          child: CategoryTabBar(),
        ),
      ),
      body: GalleryGrid(imageUrls: selectedCategory.imageUrls),
    );
  }
}
