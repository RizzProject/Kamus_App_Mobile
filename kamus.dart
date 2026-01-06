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
        primarySwatch: Colors.green,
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

  // Arah terjemahan
  bool jawaKeIndonesia = true;

  String hasilTerjemahan = "";

  // ===== DATA KAMUS LOKAL =====
  final Map<String, String> kamusJawaIndonesia = {
    "aku": "saya",
    "turu": "tidur",
    "banyu": "air",
    "sekolah": "sekolah",
    "mlaku": "jalan",
  };

  final Map<String, String> kamusIndonesiaJawa = {
    "aku": "saya",
    "tidur": "turu",
    "air": "banyu",
    "jalan": "mlaku",
    "sekolah": "sekolah",
  };

  // ===== PROSES TERJEMAHAN LIVE =====
  void terjemahkan(String teks) {
    setState(() {
      if (teks.isEmpty) {
        hasilTerjemahan = "";
        return;
      }

      String kata = teks.toLowerCase();

      if (jawaKeIndonesia) {
        hasilTerjemahan = kamusJawaIndonesia[kata] ?? "Kata tidak ditemukan";
      } else {
        hasilTerjemahan = kamusIndonesiaJawa[kata] ?? "Kata tidak ditemukan";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kamus Jawa - Indonesia"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ===== PILIH ARAH TERJEMAHAN =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(jawaKeIndonesia ? "Jawa → Indonesia" : "Indonesia → Jawa"),
                Switch(
                  value: jawaKeIndonesia,
                  onChanged: (value) {
                    setState(() {
                      jawaKeIndonesia = value;
                      hasilTerjemahan = "";
                      inputController.clear();
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ===== INPUT TEKS =====
            TextField(
              controller: inputController,
              onChanged: terjemahkan, // LIVE TRANSLATE
              decoration: const InputDecoration(
                labelText: "Masukkan kata",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            // ===== HASIL TERJEMAHAN =====
            const Text(
              "Hasil Terjemahan:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                hasilTerjemahan,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
