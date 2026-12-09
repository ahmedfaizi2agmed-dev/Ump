# لعبة UMP: جزيرة المغامرة (مشروع أندرويد)

مشروع WebView يغلّف اللعبة (app/src/main/assets/index.html) ويشغّلها بملء الشاشة بالوضع الأفقي، بدون إنترنت.

## الطريقة 1: بدون Android Studio (GitHub)
1. أنشئ مستودعًا جديدًا على GitHub وارفع محتويات هذا المجلد كما هي (مع مجلد .github).
2. افتح تبويب Actions وشغّل Build APK (أو ينطلق تلقائيًا بعد الرفع).
3. بعد انتهائه نزّل ملف ump-game-apk من قسم Artifacts، وبداخله app-debug.apk.

## الطريقة 2: Android Studio
افتح المجلد، ثم Build ثم Build APK(s). الملف يظهر في app/build/outputs/apk/debug/app-debug.apk

## ملاحظات
- ملف debug موقّع بمفتاح التجربة، ويصلح للتثبيت المباشر على الجوال. للنشر على المتجر تحتاج توقيع release بمفتاحك.
- لتحديث اللعبة استبدل index.html في مجلد assets ثم ابنِ من جديد.
