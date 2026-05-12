# Flutter Gallery App

Riverpod 상태 관리를 활용한 갤러리 앱입니다.
캠핑/여행 두 카테고리의 이미지를 탭 전환으로 탐색할 수 있습니다.

## 주요 기능

- **캠핑 갤러리 / 여행 갤러리** 2개 메뉴 버튼 (AppBar 하단 배치)
- 메뉴 클릭 시 하단 본문의 갤러리 콘텐츠가 해당 카테고리로 전환
- 카테고리당 6장의 네트워크 이미지를 GridView로 표시
- **flutter_riverpod** `NotifierProvider` + `ref.watch` / `ref.read`로 상태 관리

## 기술 스택

| 항목 | 내용 |
|------|------|
| Framework | Flutter 3.41.x |
| 상태 관리 | flutter_riverpod 3.x (NotifierProvider) |
| 이미지 | Unsplash 네트워크 URL |
| UI | Material 3, GridView |

## 실행 방법

```bash
# 1. 의존성 설치
flutter pub get

# 2. 앱 실행 (에뮬레이터 또는 실제 기기 연결 필요)
flutter run

# 웹으로 실행
flutter run -d chrome
```

## 프로젝트 구조

```
lib/
└── main.dart          # 앱 전체 코드 (Provider, UI)
```

## 상태 관리 구조

```
GalleryCategory (enum)
  ├── camping
  └── travel

selectedCategoryProvider (NotifierProvider)
  └── SelectedCategoryNotifier (Notifier<GalleryCategory>)
       ├── build() → 초기값 camping
       └── select(category) → 상태 변경

galleryImagesProvider (Provider)
  └── Map<GalleryCategory, List<String>> → 카테고리별 이미지 URL

GalleryHomePage (ConsumerWidget)
  ├── ref.watch(selectedCategoryProvider) → 카테고리 구독
  └── ref.read(selectedCategoryProvider.notifier).select() → 카테고리 변경
```
