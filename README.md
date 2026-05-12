# Flutter Gallery App

Riverpod 상태 관리를 활용한 갤러리 앱입니다.
캠핑/여행 두 카테고리의 이미지를 탭 전환으로 탐색할 수 있습니다.

## 주요 기능

- **캠핑 갤러리 / 여행 갤러리** 2개 메뉴 버튼 (AppBar 하단 배치)
- 메뉴 클릭 시 하단 본문의 갤러리 콘텐츠가 해당 카테고리로 전환
- 카테고리당 6장의 네트워크 이미지를 GridView(2열)로 표시
- 이미지 로딩 인디케이터 및 에러 폴백 처리

## 기술 스택

| 항목 | 버전/내용 |
|------|-----------|
| Flutter SDK | 3.41.x (Stable) |
| Dart | 3.11.x |
| 상태 관리 | flutter_riverpod 3.x — `NotifierProvider` |
| UI | Material 3, `GridView.builder` |
| 이미지 소스 | Unsplash 네트워크 URL |

## 아키텍처

비즈니스 로직 / 상태 관리 / UI를 역할별로 분리한 구조입니다.

```
사용자 탭 클릭
    │
    ▼
CategoryTabBar (Widget)
    │  ref.read(provider.notifier).select(category)
    ▼
SelectedCategoryNotifier (Provider)
    │  state = category
    ▼
GalleryHomePage (Screen)
    │  ref.watch(provider) → 카테고리 변경 감지
    ▼
GalleryGrid → GalleryImageCard (Widget)
    │  selectedCategory.imageUrls 렌더링
    ▼
화면 갱신
```

### 상태 관리 흐름

| 역할 | 클래스/함수 | 설명 |
|------|-------------|------|
| 상태 정의 | `SelectedCategoryNotifier` | `Notifier<GalleryCategory>` — 현재 선택 카테고리 관리 |
| 상태 구독 | `ref.watch(selectedCategoryProvider)` | 카테고리 변경 시 위젯 자동 리빌드 |
| 상태 변경 | `ref.read(selectedCategoryProvider.notifier).select()` | 탭 클릭 시 카테고리 전환 |

## 프로젝트 구조

```
lib/
├── main.dart                          # 앱 진입점 (ProviderScope + MaterialApp)
│
├── models/
│   └── gallery_category.dart          # 비즈니스 모델
│                                      #   GalleryCategory enum (label, icon, imageUrls)
│
├── providers/
│   └── gallery_provider.dart          # Riverpod 상태 관리
│                                      #   SelectedCategoryNotifier + selectedCategoryProvider
│
├── screens/
│   └── gallery_home_page.dart         # 화면 조합 (Scaffold + AppBar + 위젯 배치)
│
└── widgets/
    ├── category_tab_bar.dart          # 카테고리 탭 메뉴 바 (ConsumerWidget)
    ├── gallery_grid.dart              # 이미지 그리드 레이아웃
    └── gallery_image_card.dart        # 개별 이미지 카드 (로딩/에러 처리 포함)
```

### 계층별 역할

| 계층 | 디렉터리 | 책임 |
|------|----------|------|
| **Model** | `models/` | 도메인 데이터 정의 — enum에 label, icon, imageUrls 캡슐화 |
| **Provider** | `providers/` | 상태 관리 로직 — UI와 독립적으로 테스트 가능 |
| **Screen** | `screens/` | 화면 단위 위젯 조합 — 비즈니스 로직 없음 |
| **Widget** | `widgets/` | 재사용 가능한 UI 컴포넌트 — 단일 책임 |

## 실행 방법

### 사전 요구사항

- Flutter SDK 3.41.x 이상 설치
- Android 에뮬레이터, iOS 시뮬레이터, 또는 Chrome 브라우저

### 실행

```bash
# 1. 저장소 클론
git clone https://github.com/VelkaressiaBlutkrone/flutter-example-mng.git
cd flutter-example-mng

# 2. 의존성 설치
flutter pub get

# 3. 앱 실행
flutter run

# 웹 브라우저로 실행
flutter run -d chrome

# 특정 디바이스 지정
flutter devices          # 연결된 디바이스 목록 확인
flutter run -d <device>  # 디바이스 ID 지정
```

### 빌드

```bash
# Android APK
flutter build apk

# Web
flutter build web
```
