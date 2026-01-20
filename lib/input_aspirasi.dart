import 'package:aspirasi_1/lihat_aspirasi.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class inputAspirasi extends StatefulWidget {
  const inputAspirasi({super.key});

  @override
  State<inputAspirasi> createState() => _inputAspirasiState();
}

class _inputAspirasiState extends State<inputAspirasi> {
  String? selectedClass;
  String? selectedCategory;

  final nisController = TextEditingController();
  final lokasiController = TextEditingController();
  final keteranganController = TextEditingController();
  final Box aspirasi = Hive.box('aspirasi');

  void showNotif(String message, Color color) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textAlign: TextAlign.center,
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void save() {
    if (nisController.text.isEmpty ||
        lokasiController.text.isEmpty ||
        keteranganController.text.isEmpty) {
      showNotif("Semua field wajib diisi", Colors.red);
      return;
    }
    aspirasi.add({
      'nis': nisController.text,
      'kelas': selectedClass,
      'kategori': selectedCategory,
      'lokasi': lokasiController.text,
      'keterangan': keteranganController.text,
      'tanggal': DateTime.now().toString(),
      'respon': "Belum ada respon",
      'status': "Menunggu",
    });
    showNotif("Aspirasi berhasil disimpan", Colors.green);
    nisController.clear();
    lokasiController.clear();
    keteranganController.clear();
    setState(() {
      selectedClass = null;
      selectedCategory = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Form Aspirasi",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.admin_panel_settings,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: nisController,
              decoration: const InputDecoration(
                labelText: "NIS",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedClass,
              decoration: const InputDecoration(
                labelText: "Kelas",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "XII RPL 1", child: Text("XII RPL 1")),
                DropdownMenuItem(value: "XII RPL 2", child: Text("XII RPL 2")),
                DropdownMenuItem(value: "XII TKJ 1", child: Text("XII TKJ 1")),
                DropdownMenuItem(value: "XII TKJ 2", child: Text("XII TKJ 2")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedClass = value;
                });
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: const InputDecoration(
                labelText: "Kategori",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Sarana Kelas",
                  child: Text("Sarana Kelas"),
                ),
                DropdownMenuItem(
                  value: "Laboratorium",
                  child: Text("Laboratorium"),
                ),
                DropdownMenuItem(
                  value: "Toilet",
                  child: Text("Toilet"),
                ),
                DropdownMenuItem(
                  value: "Perpustakaan",
                  child: Text("Perpustakaan"),
                ),
                DropdownMenuItem(
                  value: "Lain-lain",
                  child: Text("Lain-lain"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: lokasiController,
              decoration: const InputDecoration(
                labelText: "Lokasi",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: keteranganController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Keterangan",
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: save,
                style: ElevatedButton.styleFrom(
                  side: const BorderSide(color: Colors.blue),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Kirim Aspirasi",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const lihatAspirasi(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Lihat Aspirasi",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
