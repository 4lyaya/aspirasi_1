import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class lihatAspirasi extends StatelessWidget {
  const lihatAspirasi({super.key});

  @override
  Widget build(BuildContext context) {
    final Box aspirasiBox = Hive.box('aspirasi');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Daftar Aspirasi",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: aspirasiBox.isEmpty
          ? const Center(
              child: Text(
                "Belum ada aspirasi",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: aspirasiBox.length,
              itemBuilder: (context, index) {
                final data = aspirasiBox.getAt(index);

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              data['kelas'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                data['status'],
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Text(
                          data['kategori'],
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          data['keterangan'],
                          style: const TextStyle(fontSize: 14),
                        ),

                        const SizedBox(height: 8),

                        Divider(),

                        Text(
                          "Lokasi: ${data['lokasi']}",
                          style: const TextStyle(fontSize: 12),
                        ),
                        Text(
                          "NIS: ${data['nis']}",
                          style: const TextStyle(fontSize: 12),
                        ),
                        Text(
                          "Tanggal: ${data['tanggal']}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
