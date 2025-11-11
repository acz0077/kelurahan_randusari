// lib/widgets/card_penduduk.dart
// Komponen untuk menampilkan 1 data penduduk dalam bentuk kartu UI

import 'package:flutter/material.dart';

class CardPenduduk extends StatelessWidget {
  final String nama;
  final String alamat;
  final String nik;
  final String? rtRw;
  final String? status;
  final VoidCallback? onTap;

  const CardPenduduk({
    super.key,
    required this.nama,
    required this.alamat,
    required this.nik,
    this.rtRw,
    this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Ikon profil penduduk
              const Icon(Icons.person_pin, size: 48, color: Colors.green),
              const SizedBox(width: 16),

              // Informasi penduduk
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nama,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "NIK: $nik",
                      style: const TextStyle(color: Colors.black54),
                    ),
                    Text(alamat, style: const TextStyle(color: Colors.black87)),
                    if (rtRw != null)
                      Text(
                        "RT/RW: $rtRw",
                        style: const TextStyle(color: Colors.black54),
                      ),
                    if (status != null)
                      Container(
                        margin: const EdgeInsets.only(top: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: status == 'Aktif'
                              ? Colors.green.shade100
                              : Colors.red.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          status!,
                          style: TextStyle(
                            color: status == 'Aktif'
                                ? Colors.green.shade800
                                : Colors.red.shade800,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
