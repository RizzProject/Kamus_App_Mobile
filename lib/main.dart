import 'package:flutter/material.dart';

void main() {
  runApp(const KamusApp());
}

class KamusApp extends StatelessWidget {
  const KamusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kamus Jawa - Indonesia',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3949AB),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
        textTheme: const TextTheme(
          bodyMedium:
              TextStyle(fontSize: 15, height: 1.5, color: Color(0xFF37474F)),
          titleMedium: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A237E)),
          titleLarge: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A237E)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3949AB),
            foregroundColor: Colors.white,
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 3,
          ),
        ),
      ),
      home: const KamusPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class KamusPage extends StatefulWidget {
  const KamusPage({super.key});

  @override
  State<KamusPage> createState() => _KamusPageState();
}

class _KamusPageState extends State<KamusPage> {
  // Controller input teks
  final TextEditingController inputController = TextEditingController();

  // Pilihan bahasa & arah terjemahan
  String bahasaDaerah = 'jawa'; // 'sunda', 'jawa', 'batak', 'bali'
  bool daerahKeIndonesia = true;

  String hasilTerjemahan = "";

  // ===== DATA KAMUS LOKAL =====
  final Map<String, String> kamusJawaIndonesia = {
    "dolan": "main",
    "turu": "tidur",
    "isin": "malu",
    "opo": "apa",
    "kapan": "kapan",
    "aku": "saya",
    "koe": "kamu",
    "nuwun sewu": "permisi",
    "ngapusi": "bohong",
    "ojo": "jangan",
    "lali": "lupa",
  };

  final Map<String, String> kamusIndonesiaJawa = {
    "main": "dolan",
    "tidur": "turu",
    "malu": "isin",
    "apa": "opo",
    "kapan": "kapan",
    "saya": "aku",
    "kamu": "koe",
    "permisi": "nuwun sewu",
    "bohong": "ngapusi",
    "jangan": "ojo",
    "lupa": "lali",
  };

  // ===== DATA KAMUS LOKAL - SUNDA =====
  final Map<String, String> kamusSundaIndonesia = {
    "ulin": "main",
    "sare": "tidur",
    "isin": "malu",
    "naon": "apa",
    "iraha": "kapan",
    "abdi": "saya",
    "maneh": "kamu",
    "punten": "permisi",
    "ngawadul": "bohong",
    "tong": "jangan",
    "hilap": "lupa",
  };

  final Map<String, String> kamusIndonesiaSunda = {
    "main": "ulin",
    "tidur": "sare",
    "malu": "isin",
    "apa": "naon",
    "kapan": "iraha",
    "saya": "abdi",
    "kamu": "maneh",
    "permisi": "punten",
    "bohong": "ngawadul",
    "jangan": "tong",
    "lupa": "hilap",
  };

  // ===== DATA KAMUS LOKAL - BATAK =====
  final Map<String, String> kamusBatakIndonesia = {
    "halak": "orang",
    "ina": "ibu",
    "amang": "ayah",
    "anak": "anak",
    "sada": "satu",
    "dua": "dua",
    "telu": "tiga",
    "opat": "empat",
    "lima": "lima",
    "aek": "air",
    "suhun": "panas",
  };

  final Map<String, String> kamusIndonesiaBatak = {
    "orang": "halak",
    "ibu": "ina",
    "ayah": "amang",
    "anak": "anak",
    "satu": "sada",
    "dua": "dua",
    "tiga": "telu",
    "empat": "opat",
    "lima": "lima",
    "air": "aek",
    "panas": "suhun",
  };

  // ===== DATA KAMUS LOKAL - BALI =====
  final Map<String, String> kamusBaliIndonesia = {
    "ring": "di",
    "belog": "bodoh",
    "bagus": "bagus",
    "selem": "malam",
    "enjing": "pagi",
    "awak": "saya",
    "makak": "makan",
    "nginum": "minum",
    "tama": "masuk",
    "buka": "buka",
    "inang": "ibu",
  };

  final Map<String, String> kamusIndonesiaBali = {
    "di": "ring",
    "bodoh": "belog",
    "bagus": "bagus",
    "malam": "selem",
    "pagi": "enjing",
    "saya": "awak",
    "makan": "makak",
    "minum": "nginum",
    "masuk": "tama",
    "buka": "buka",
    "ibu": "inang",
  };

  // ===== HELPER =====
  String getNamaBahasa(String kode) {
    const map = {
      'sunda': 'Sunda',
      'jawa': 'Jawa',
      'batak': 'Batak',
      'bali': 'Bali',
    };
    return map[kode] ?? 'Jawa';
  }

  Map<String, String> getKamusDaerahIndonesia() {
    switch (bahasaDaerah) {
      case 'sunda':
        return kamusSundaIndonesia;
      case 'batak':
        return kamusBatakIndonesia;
      case 'bali':
        return kamusBaliIndonesia;
      case 'jawa':
      default:
        return kamusJawaIndonesia;
    }
  }

  Map<String, String> getKamusIndonesiaDaerah() {
    switch (bahasaDaerah) {
      case 'sunda':
        return kamusIndonesiaSunda;
      case 'batak':
        return kamusIndonesiaBatak;
      case 'bali':
        return kamusIndonesiaBali;
      case 'jawa':
      default:
        return kamusIndonesiaJawa;
    }
  }

  String getContohKata() {
    switch (bahasaDaerah) {
      case 'sunda':
        return daerahKeIndonesia ? "ulin, sare, naon" : "main, tidur, apa";
      case 'batak':
        return daerahKeIndonesia ? "halak, ina, sada" : "orang, ibu, satu";
      case 'bali':
        return daerahKeIndonesia ? "ring, belog, makak" : "di, bodoh, makan";
      case 'jawa':
      default:
        return daerahKeIndonesia
            ? "dolan, turu, ngapusi"
            : "main, tidur, bohong";
    }
  }

  // ===== PROSES TERJEMAHAN LIVE =====
  void terjemahkan(String teks) {
    setState(() {
      if (teks.isEmpty) {
        hasilTerjemahan = "";
        return;
      }

      String kata = teks.toLowerCase();

      if (daerahKeIndonesia) {
        hasilTerjemahan =
            getKamusDaerahIndonesia()[kata] ?? "Kata tidak ditemukan";
      } else {
        hasilTerjemahan =
            getKamusIndonesiaDaerah()[kata] ?? "Kata tidak ditemukan";
      }
    });
  }

  void reset() {
    setState(() {
      inputController.clear();
      hasilTerjemahan = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final namaBahasa = getNamaBahasa(bahasaDaerah);

    return Scaffold(
      appBar: AppBar(
        title: Text("Kamus $namaBahasa - Indonesia"),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo.shade50, Colors.blue.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 32,
              vertical: isMobile ? 16 : 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isMobile ? 16 : 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Terjemah Kata $namaBahasa ↔ Indonesia",
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 18),

                      // ===== DROPDOWN PILIH BAHASA =====
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Pilih Bahasa Daerah",
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.indigo.shade100,
                                      width: 1.2),
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: DropdownButton<String>(
                                  value: bahasaDaerah,
                                  isExpanded: true,
                                  underline: const SizedBox(),
                                  icon: const Icon(Icons.language,
                                      color: Color(0xFF3949AB)),
                                  items: const [
                                    DropdownMenuItem(
                                        value: 'sunda', child: Text('Sunda')),
                                    DropdownMenuItem(
                                        value: 'jawa', child: Text('Jawa')),
                                    DropdownMenuItem(
                                        value: 'batak', child: Text('Batak')),
                                    DropdownMenuItem(
                                        value: 'bali', child: Text('Bali')),
                                  ],
                                  onChanged: (val) {
                                    setState(() {
                                      bahasaDaerah = val ?? 'jawa';
                                      hasilTerjemahan = "";
                                      inputController.clear();
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ===== PILIH ARAH TERJEMAHAN =====
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: Colors.indigo.shade100, width: 1.2),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              daerahKeIndonesia
                                  ? "$namaBahasa → Indonesia"
                                  : "Indonesia → $namaBahasa",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Switch(
                              value: daerahKeIndonesia,
                              activeColor: const Color(0xFF3949AB),
                              onChanged: (value) {
                                setState(() {
                                  daerahKeIndonesia = value;
                                  hasilTerjemahan = "";
                                  inputController.clear();
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ===== INPUT TEKS =====
                      Text(
                        "Masukkan kata",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: inputController,
                        onChanged: terjemahkan,
                        decoration: InputDecoration(
                          hintText: "Contoh: ${getContohKata()}",
                          prefixIcon: const Icon(Icons.search,
                              color: Color(0xFF3949AB)),
                          suffixIcon: inputController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    reset();
                                  },
                                )
                              : null,
                        ),
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 18),

                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.refresh, size: 18),
                          label: const Text("Bersihkan"),
                          onPressed: reset,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ===== HASIL TERJEMAHAN =====
                      Text(
                        "Hasil Terjemahan",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.indigo.shade100,
                              Colors.blue.shade100
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.indigo.shade200, width: 1.4),
                        ),
                        child: Text(
                          hasilTerjemahan.isEmpty
                              ? "Tunggu hasil terjemahan di sini..."
                              : hasilTerjemahan,
                          style: TextStyle(
                            fontSize: isMobile ? 18 : 20,
                            fontWeight: FontWeight.w700,
                            color: hasilTerjemahan.isEmpty
                                ? Colors.grey.shade500
                                : const Color(0xFF1A237E),
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
