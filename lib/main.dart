import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- Riverpod 상태 관리 ---

// 갤러리 카테고리 enum
enum GalleryCategory { camping, travel }

// 현재 선택된 카테고리를 관리하는 Notifier
class SelectedCategoryNotifier extends Notifier<GalleryCategory> {
  @override
  GalleryCategory build() => GalleryCategory.camping;

  void select(GalleryCategory category) {
    state = category;
  }
}

// NotifierProvider로 상태 제공
final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, GalleryCategory>(
  SelectedCategoryNotifier.new,
);

// 카테고리별 이미지 URL 데이터
final galleryImagesProvider =
    Provider<Map<GalleryCategory, List<String>>>((ref) {
  return {
    GalleryCategory.camping: [
      'https://images.unsplash.com/photo-1504280390367-361c6d9f38f4?w=400',
      'https://images.unsplash.com/photo-1487730116645-74489c95b41b?w=400',
      'https://images.unsplash.com/photo-1510312305653-8ed496efae75?w=400',
      'https://images.unsplash.com/photo-1517824806704-9040b037703b?w=400',
      'https://images.unsplash.com/photo-1478131143263-fc31ea032154?w=400',
      'https://images.unsplash.com/photo-1532339142463-fd0a8979791a?w=400',
    ],
    GalleryCategory.travel: [
      'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=400',
      'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=400',
      'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400',
      'https://images.unsplash.com/photo-1530789253388-582c481c54b0?w=400',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400',
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=400',
    ],
  };
});

// --- 앱 진입점 ---

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gallery App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const GalleryHomePage(),
    );
  }
}

// --- 갤러리 홈 화면 ---

class GalleryHomePage extends ConsumerWidget {
  const GalleryHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch로 현재 선택된 카테고리를 구독 → 변경 시 자동 리빌드
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final allImages = ref.watch(galleryImagesProvider);
    final images = allImages[selectedCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('갤러리 앱'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Row(
            children: [
              _MenuButton(
                label: '캠핑 갤러리',
                icon: Icons.forest,
                isSelected: selectedCategory == GalleryCategory.camping,
                onPressed: () {
                  // ref.read로 상태 변경 (리빌드 없이 메서드 호출)
                  ref
                      .read(selectedCategoryProvider.notifier)
                      .select(GalleryCategory.camping);
                },
              ),
              _MenuButton(
                label: '여행 갤러리',
                icon: Icons.flight,
                isSelected: selectedCategory == GalleryCategory.travel,
                onPressed: () {
                  ref
                      .read(selectedCategoryProvider.notifier)
                      .select(GalleryCategory.travel);
                },
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: images.length,
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                images[index],
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 48),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

// --- 메뉴 버튼 위젯 ---

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey,
                size: 20,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
