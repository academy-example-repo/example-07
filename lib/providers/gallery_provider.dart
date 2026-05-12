import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/gallery_category.dart';

class SelectedCategoryNotifier extends Notifier<GalleryCategory> {
  @override
  GalleryCategory build() => GalleryCategory.camping;

  void select(GalleryCategory category) {
    state = category;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, GalleryCategory>(
  SelectedCategoryNotifier.new,
);
