# أهل الحق — تطبيق اجتماعات فيديو وصوت أندرويد شبيه بـ Zoom

- **المطور والمبرمج:** حسون العبيدي
- **للتواصل مع الدعم الفني:** `07765875662`

مشروع متكامل لبناء تطبيق اجتماعات أونلاين للأندرويد بواجهة عربية كاملة باستخدام **Kotlin + Jetpack Compose** وخادم **LiveKit (WebRTC SFU)** مع خادم إصدار التوكنات **Node.js / Express**.

---

## هيكل المشروع

```text
ZoomMeetApp/
├── docker-compose.yml       # تشغيل خادم LiveKit SFU محلياً للتجربة
├── server/                  # خادم Node.js لإصدار رموز الاجتماعات وتوكنات LiveKit
│   ├── src/
│   │   ├── app.js
│   │   └── index.js
│   ├── test/
│   │   └── app.test.js
│   ├── .env.example
│   └── package.json
└── android/                 # مشروع Android Studio (Kotlin + Jetpack Compose)
    ├── app/
    │   ├── build.gradle.kts
    │   └── src/main/
    │       ├── AndroidManifest.xml
    │       └── java/com/zoommeet/app/
    │           ├── MainActivity.kt
    │           ├── data/TokenApiClient.kt
    │           ├── model/MeetingModels.kt
    │           ├── ui/components/MeetingComponents.kt
    │           ├── ui/screens/HomeScreen.kt
    │           ├── ui/screens/MeetingScreen.kt
    │           ├── ui/theme/Theme.kt
    │           └── ui/viewmodel/HomeViewModel.kt
    ├── build.gradle.kts
    ├── settings.gradle.kts
    └── gradle/libs.versions.toml
```

---

## الميزات المتوفرة في هذه النسخة

- إنشاء اجتماع جديد مع توليد رمز اجتماع من 9 أرقام (`xxx-xxx-xxx`) ورابط دعوة (`zoommeet://join/...`).
- الانضمام لأي اجتماع عبر إدخال الرمز أو لصق رابط الدعوة أو فتح الرابط مباشرة (Deep Link).
- مكالمات فيديو وصوت جماعية عبر LiveKit SFU مع شبكة فيديو تفاعلية ومؤشر المتحدث النشط.
- التحكم الكامل أثناء الاجتماع: كتم/تفعيل الميكروفون، تشغيل/إيقاف الكاميرا، تبديل الكاميرا الأمامية/الخلفية، مكبر الصوت.
- قائمة المشاركين المباشرة مع حالة الميكروفون والكاميرا ونسخ الدعوة.
- دردشة نصية فورية داخل الاجتماع عبر LiveKit DataChannel.

---

## خطوات التشغيل

### 1. تشغيل خادم LiveKit (محلياً أو عبر السحابة)

**الخيار أ — محلياً عبر Docker:**
```bash
cd ZoomMeetApp
docker compose up -d
```
سيعمل LiveKit في وضع التطوير على المنفذ `7880` بالبيانات الافتراضية (`devkey` / `secret`).

**الخيار ب — LiveKit Cloud:**
أنشئ مشروعاً مجانياً على LiveKit Cloud واحصل على `LIVEKIT_URL` و`LIVEKIT_API_KEY` و`LIVEKIT_API_SECRET`.

---

### 2. تشغيل خادم التوكنات (Node.js)

```bash
cd ZoomMeetApp/server
copy .env.example .env
npm install
npm test
npm start
```

> إذا كنت ستجرّب من **هاتف أندرويد حقيقي** على نفس شبكة Wi-Fi (وليس محاكي Android Studio)، عدّل `LIVEKIT_URL` في `.env` إلى `ws://<IP-جهازك>:7880`، وعدّل عنوان خادم التوكن من أيقونة الإعدادات داخل التطبيق إلى `http://<IP-جهازك>:3000`.

---

### 3. فتح وتشغيل تطبيق الأندرويد

1. افتح مجلد `ZoomMeetApp/android` في **Android Studio** (Ladybug أو أحدث مع JDK 17).
2. انتظر اكتمال Gradle Sync (سيقوم بتنزيل مكتبات Jetpack Compose و`livekit-android:2.31.0` و`livekit-android-compose-components:2.4.2`).
3. شغّل التطبيق على المحاكي أو على هاتف حقيقي.
