# HarakatdaHayot

Flutter-da yozilgan sport va sog'lom turmush tarzini qo'llab-quvvatlovchi mobil ilova.

## Ilovaning imkoniyatlari

- **Onboarding** — 3 ta slaydli kirish ekrani (SharedPreferences orqali faqat bir marta ko'rsatiladi)
- **Login/Register** — Telefon + parol, Google va Universitet orqali kirish
- **Bosh sahifa** — Haftalik faollik grafigi, tezkor mashqlar, motivatsiya banneri
- **Mashqlar** — 8 ta mashq (Cardio, Kuch, Yoga, Stretching, HIIT), har biri bosqichli ko'rsatma bilan
- **Faollik** — GPS qadam, kaloriya, fl_chart asosidagi chiziqli grafik
- **Do'kon** — Real Unsplash rasmlari bilan 8 ta mahsulot, UniCoin tizimi
- **Profil** — Til, bildirishnoma, yutuqlar, tarix, yordam, chiqish

## Texnologiyalar

- Flutter 3.44.0 (Dart)
- fl_chart — faollik grafiklari
- smooth_page_indicator — onboarding
- google_fonts — Poppins shrifti
- shared_preferences — sessiya va onboarding holati

## Qurilish

```bash
flutter pub get
flutter run                        # debug
flutter build apk --release        # release APK
```

Release APK: `build/app/outputs/flutter-apk/app-release.apk`

---

## Loyiha tarixi

### Boshlang'ich holat
- Foydalanuvchi tayyor APK faylini taqdim etdi (`app-release.apk`)
- APK JADX 1.5.5 bilan dekompil qilindi — Flutter/Dart loyiha ekanligi aniqlandi
- Dart AOT kompilyatsiyasi sababli original manba kod tiklab bo'lmadi

### Figma dizayn asosida qayta qurilish
- Figma URL orqali UniSport dizayn tizimi o'rganildi
- To'liq Flutter loyihasi noldan yozildi: 9 ta ekran, qorong'u mavzu, `#4ADE80` yashil rang tizimi
- Loyiha nomi `HarakatdaHayot` deb o'zgartirildi

### Ekranlar va funksiyalar
| Fayl | Tavsif |
|------|--------|
| `splash_screen.dart` | Animatsiyali logo, SharedPreferences navigatsiyasi |
| `onboarding_screen.dart` | Emoji slaydlar (💪 📊 🏆), SmoothPageIndicator |
| `login_screen.dart` | Brending, ijtimoiy kirish tugmalari |
| `home_screen.dart` | ProgressRing, mashq kartalar, haftalik bar chart |
| `activity_screen.dart` | fl_chart LineChart, qadam tarixi |
| `exercises_screen.dart` | 6 ta filtr, bosqichli ko'rsatma bilan sürüklenebilir sheet |
| `shop_screen.dart` | Unsplash real rasmlari, coin balansi tekshiruvi |
| `profile_screen.dart` | 7 ta ishlovchi dialog funksiyasi |
| `accessibility_screen.dart` | Matn hajmi, kontrast, harakat sozlamalari |

### Build muammolari va yechimlar

| Muammo | Yechim |
|--------|--------|
| `CardTheme` → `CardThemeData` | Flutter 3.44.0 uchun sinf nomi o'zgartirildi |
| Gradle 8.3 (min 8.7 kerak) | `gradle-wrapper.properties` yangilandi |
| AGP 9+ Groovy DSL muammosi | `build.gradle` o'chirildi, faqat `build.gradle.kts` qoldirildi |
| AGP 9+ `kotlinOptions` deprecated xatosi | `@file:Suppress("DEPRECATION")`, `kotlin { jvmToolchain(21) }` |
| Gradle 8.x (AGP 9 uchun min 9.1.0 kerak) | `gradle-9.1.0-all.zip` ga yangilandi |
| CMake 3.22.1 Windows crash (`0xC000000F`) | CMake 3.31.6 o'rnatildi va 3.22.1 o'rniga qo'yildi |
| Kotlin incremental cross-drive xato (C: vs D:) | `kotlin.incremental=false` `gradle.properties`ga qo'shildi |
| Java/Kotlin JVM target mos emas (17 vs 21) | Ikkalasi `VERSION_21` / `jvmToolchain(21)` ga o'zgartirildi |

### Natija
- Flutter web — Chrome'da muvaffaqiyatli ishga tushirildi
- Release APK — `build/app/outputs/flutter-apk/app-release.apk` (49.8 MB)
