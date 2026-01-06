# 📚 Dokumentasi Aplikasi Kamus Bahasa Daerah - Indonesia

## 🎯 Ringkasan Fitur

Aplikasi Flutter Kamus Bahasa Daerah - Indonesia adalah aplikasi terjemahan offline yang mendukung 4 bahasa daerah Indonesia:
- **Sunda** (11+ kosakata)
- **Jawa** (11+ kosakata)
- **Batak** (11+ kosakata)
- **Bali** (11+ kosakata)

Aplikasi ini berfungsi sepenuhnya offline, responsif di Chrome, dan menggunakan Flutter Material Design.

---

## 🏗️ Struktur Aplikasi

### 1. **KamusApp (Widget Utama)**
- Mendefinisikan tema aplikasi dengan Material Design 3
- AppBar biru (#1565C0) dengan styling profesional
- Theme global untuk TextField dan ElevatedButton

### 2. **KamusPage (StatefulWidget)**
- Halaman utama aplikasi
- Mengelola state bahasa dan arah terjemahan

### 3. **_KamusPageState (State)**
Mengandung:
- **Data Kamus**: 4 set Map untuk setiap bahasa (daerah → Indonesia & Indonesia → daerah)
- **Controller**: TextEditingController untuk input
- **State Variables**:
  - `bahasaDaerah`: Pilihan bahasa (sunda, jawa, batak, bali)
  - `daerahKeIndonesia`: Arah terjemahan (true = daerah ke Indonesia)
  - `hasilTerjemahan`: Hasil terjemahan saat ini

---

## 💾 Data Kamus Lokal (Offline)

### Bahasa Sunda (11 kosakata)
```
Sunda → Indonesia:
ulin → main
sare → tidur
isin → malu
naon → apa
iraha → kapan
abdi → saya
maneh → kamu
punten → permisi
ngawadul → bohong
tong → jangan
hilap → lupa
```

### Bahasa Jawa (11 kosakata)
```
Jawa → Indonesia:
ndang → jangan
enggal → cepat
sethitik → sebentar
kondhang → terkenal
adil → adil
bareng → bersama
bapak → ayah
ibu → ibu
anak → anak
pamit → permisi
leren → berhenti
```

### Bahasa Batak (11 kosakata)
```
Batak → Indonesia:
halak → orang
ina → ibu
amang → ayah
anak → anak
sada → satu
dua → dua
telu → tiga
opat → empat
lima → lima
aek → air
suhun → panas
```

### Bahasa Bali (11 kosakata)
```
Bali → Indonesia:
ring → di
belog → bodoh
bagus → bagus
selem → malam
enjing → pagi
awak → saya
makak → makan
nginum → minum
tama → masuk
buka → buka
inang → ibu
```

---

## 🔄 Alur Kerja Aplikasi

### 1. **Inisialisasi**
```
main() → KamusApp → KamusPage → _KamusPageState
```

### 2. **Proses Terjemahan**
```
User Input (TextField)
    ↓
onChanged: terjemahkan()
    ↓
Convert ke lowercase
    ↓
Pilih kamus berdasarkan bahasaDaerah & daerahKeIndonesia
    ↓
Cari kata di Map
    ↓
setState() → Update hasilTerjemahan
    ↓
Tampilkan hasil di Container
```

### 3. **Perubahan Bahasa**
```
User pilih dari Dropdown
    ↓
setState() → Update bahasaDaerah
    ↓
Clear input & hasil
    ↓
AppBar & judul bagian update otomatis
    ↓
Hint text contoh berubah sesuai bahasa
```

---

## 📱 Komponen UI

### 1. **AppBar**
- Judul dinamis: "Kamus [Bahasa] – Indonesia"
- Centered, bold, size 22
- Background biru (#1565C0)

### 2. **Dropdown Pilih Bahasa**
- Card dengan elevation 2
- 4 pilihan: Sunda, Jawa, Batak, Bali
- Icon language untuk visual
- Fully responsive

### 3. **Switch Arah Terjemahan**
- Row dengan Text & Switch
- Teks dinamis: "[Bahasa] → Indonesia" atau sebaliknya
- Active color: Biru (#1565C0)

### 4. **Input Field**
- Search icon prefix
- Clear button suffix (muncul saat ada text)
- Hint text dinamis sesuai bahasa
- Rounded border radius 12
- Live translation saat mengetik

### 5. **Hasil Terjemahan**
- Container dengan gradient background
- Border biru 2px
- Text bold, size 20-24 (responsif)
- Placeholder: "Tunggu hasil terjemahan di sini..."

### 6. **Info Footer**
- Tips penggunaan
- Bullet points dengan helpful hints
- Responsive text size

---

## 🎨 Responsive Design

### Mobile (< 600px)
- Horizontal padding: 16px
- Font size heading: 24px
- Font size result: 20px

### Tablet/Desktop (≥ 600px)
- Horizontal padding: 40px
- Font size heading: 28px
- Font size result: 24px

---

## 🔧 Fungsi Helper Utama

### `getNamaBahasa(String kode)`
```dart
Returns: Nama bahasa dalam bahasa Indonesia
Input: 'sunda', 'jawa', 'batak', 'bali'
Output: 'Sunda', 'Jawa', 'Batak', 'Bali'
```

### `getKamusDaerahIndonesia()`
```dart
Returns: Map kamus bahasa daerah → Indonesia
Berdasarkan nilai bahasaDaerah saat ini
```

### `getKamusIndonesiaDaerah()`
```dart
Returns: Map kamus Indonesia → bahasa daerah
Berdasarkan nilai bahasaDaerah saat ini
```

### `terjemahkan(String teks)`
```dart
Proses live translation
- Konvert input ke lowercase
- Cari di kamus yang sesuai
- Update hasilTerjemahan via setState
```

### `getContohKata()`
```dart
Returns: Hint text dengan contoh kata sesuai bahasa & arah
Contoh: "ndang, enggal, anak" atau "jangan, cepat, anak"
```

---

## 💡 Contoh Input & Output

### Contoh 1: Sunda → Indonesia
```
Input: ulin
Output: main
```

### Contoh 2: Indonesia → Jawa
```
Input: jangan
Output: ndang
```

### Contoh 3: Batak → Indonesia
```
Input: ina
Output: ibu
```

### Contoh 4: Indonesia → Bali
```
Input: makan
Output: makak
```

### Contoh 5: Kata Tidak Ditemukan
```
Input: xyz
Output: Kata tidak ditemukan
```

---

## 🌐 Kompatibilitas

✅ **Flutter Web (Chrome)**: Fully responsive
✅ **Material 3**: Design system terbaru
✅ **Offline**: Semua data stored locally
✅ **Keyboard Input**: Live translation saat mengetik
✅ **Touch Friendly**: Dropdown, switch, button besar untuk mobile

---

## 📝 Kode Lengkap

File: `lib/main.dart` (582 lines)

### Import & Main Function
```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const KamusApp());
}
```

### Class Hierarchy
```
KamusApp (StatelessWidget)
  └─ MaterialApp
      └─ KamusPage (StatefulWidget)
          └─ _KamusPageState (State)
```

---

## 🚀 Cara Menjalankan

### Development
```bash
flutter run -d chrome
```

### Build Web
```bash
flutter build web --release
```

---

## 🎓 Penjelasan Teknis Key Points

### 1. **Live Translation**
```dart
onChanged: terjemahkan  // Triggered setiap karakter diketik
```

### 2. **State Management**
```dart
setState(() {
  // Update UI saat data berubah
})
```

### 3. **Dropdown Dinamis**
```dart
DropdownButton<String>(
  value: bahasaDaerah,
  onChanged: (newValue) { /* update state */ }
)
```

### 4. **Responsive Padding**
```dart
EdgeInsets.symmetric(
  horizontal: isMobile ? 16.0 : 40.0,
  vertical: 24.0,
)
```

### 5. **Text Case Insensitive**
```dart
String kata = teks.toLowerCase();  // Memastikan match
```

---

## 📊 Statistik Aplikasi

| Metrik | Nilai |
|--------|-------|
| Bahasa Daerah | 4 |
| Total Kosakata | 44+ |
| Lines of Code | 582 |
| Padding Levels | 5+ |
| Color Palette | Biru professional |
| Responsive Breakpoint | 600px |

---

## 🔮 Pengembangan Lebih Lanjut (Optional)

Fitur yang bisa ditambahkan:
- 🔊 Text-to-speech untuk pronounciation
- 📚 Kategori kosakata (greeting, number, animal)
- ❤️ Favorit/bookmark kata
- 📊 Statistik penggunaan
- 🌙 Dark mode
- 🎤 Voice input recognition
- 📤 Export/share terjemahan

---

**Dibuat dengan ❤️ menggunakan Flutter Material Design**

Version: 2.0 (Multi-Language Update)
Last Updated: January 6, 2026
