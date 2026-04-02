# 🔐 Google Sign-In Setup Guide

## Google Sign-In ishga tushirish uchun qadamlar

### 1️⃣ Firebase Console'da ro'yxatdan o'tish

1. [Firebase Console](https://console.firebase.google.com/) ga kiring
2. **Add project** tugmasini bosing
3. Project nomini kiriting (masalan: FitPro)
4. Google Analytics'ni yoqishingiz mumkin (optional)
5. **Create project** tugmasini bosing

### 2️⃣ Android uchun sozlash

1. Firebase Console'da **Android** ilovasini qo'shing
2. **Package name** ni kiriting: `com.example.fitpro` (yoki o'zingizning package name)
3. **SHA-1 certificate** ni olish:
   ```bash
   cd android
   ./gradlew signingReport
   ```
4. SHA-1 ni Firebase'ga qo'shing
5. **google-services.json** faylini yuklab oling
6. Ushbu faylni `android/app/` papkasiga joylashtiring

### 3️⃣ AndroidManifest.xml ni yangilash

`android/app/src/main/AndroidManifest.xml` faylida:

```xml
<manifest>
  <application>
    <!-- Google Sign-In uchun -->
    <meta-data
      android:name="com.google.android.gms.signin"
      android:value="default_web_client_id" />
  </application>
</manifest>
```

### 4️⃣ iOS uchun sozlash (agar kerak bo'lsa)

1. Firebase Console'da **iOS** ilovasini qo'shing
2. **Bundle ID** ni kiriting
3. **GoogleService-Info.plist** faylini yuklab oling
4. Ushbu faylni `ios/Runner/` papkasiga joylashtiring
5. `ios/Runner/Info.plist` da:
   ```xml
   <key>CFBundleURLTypes</key>
   <array>
     <dict>
       <key>CFBundleTypeRole</key>
       <string>Editor</string>
       <key>CFBundleURLSchemes</key>
       <array>
         <string>com.google.android.apps.auth</string>
         <string>REVERSED_CLIENT_ID</string>
       </array>
     </dict>
   </array>
   ```

### 5️⃣ Google Sign-In ni yoqish

1. Firebase Console'da **Authentication** bo'limiga o'ting
2. **Sign-in method** tabini oching
3. **Google** ni tanlang
4. **Enable** qiling
5. Support email ni tanlang
6. **Save** tugmasini bosing

### 6️⃣ Test qilish

1. Ilovani ishga tushiring:
   ```bash
   flutter run
   ```
2. Login sahifasida **Google** tugmasini bosing
3. Google account'ni tanlang
4. Agar muvaffaqiyatli bo'lsa, Home sahifasiga yo'naltiriladi

---

## 📱 Test Account qo'shish

Agar test qilayotganda muammolar bo'lsa:

1. [Google Cloud Console](https://console.cloud.google.com/) ga o'ting
2. O'zingizning project'ingizni tanlang
3. **APIs & Services** > **Credentials** ga o'ting
4. **OAuth consent screen** ni to'ldiring
5. **Test users** qo'shing

---

## 🐛 Muammolarni hal qilish

### SHA-1 xatosi:
```bash
cd android
./gradlew signingReport
```
SHA-1 ni Firebase'ga qo'shing

### "Sign-in failed" xatosi:
- Package name to'g'ri ekanligini tekshiring
- SHA-1 hash to'g'ri ekanligini tekshiring
- Google Sign-In Firebase'da yoqilganligini tekshiring

### "No current user" xatosi:
- AuthService.init() main() da chaqirilganligini tekshiring
- Internet aloqasi borligini tekshiring

---

## ✅ Tekshirish

Google Sign-In ishlayotganligini tekshirish uchun:

1. Login sahifasini oching
2. **Google** tugmasini bosing (qizil G icon)
3. Google account'lar ro'yxati chiqishi kerak
4. Account'ni tanlang
5. Home sahifasiga o'tish kerak
6. Profil sahifasida ism va email ko'rinishi kerak

---

## 🎉 Tayyor!

Google Sign-In to'liq ishlaydi! Foydalanuvchilar endi:
- ✅ Google account orqali kirishlari mumkin
- ✅ Ma'lumotlar saqlanadi
- ✅ Logout qilganda Google'dan ham chiqiladi
- ✅ Keyingi safar avtomatik kiradi

---

## 📚 Qo'shimcha ma'lumot

- [Google Sign-In for Flutter](https://pub.dev/packages/google_sign_in)
- [Firebase Authentication](https://firebase.google.com/docs/auth)
- [Flutter Firebase Setup](https://firebase.flutter.dev/docs/overview)
