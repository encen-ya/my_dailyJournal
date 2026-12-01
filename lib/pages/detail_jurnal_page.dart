import 'package:flutter/material.dart';
import 'package:mydj/data/data_provider.dart';
import 'package:mydj/data/jurnal.dart';
import 'package:mydj/pages/buat_jurnal_page.dart';
import 'package:provider/provider.dart';

class DetailJurnalPage extends StatefulWidget {
  final Jurnal jurnal;
  const DetailJurnalPage({super.key, required this.jurnal});

  @override
  State<DetailJurnalPage> createState() => _DetailJurnalPageState();
}

class _DetailJurnalPageState extends State<DetailJurnalPage> {
  // Ambil data terbaru dari provider (biar langsung update setelah diedit).
  Jurnal _jurnalTerbaru() {
    final List<Jurnal> daftar = context.watch<DataProvider>().jurnalTersimpan;
    for (final jurnal in daftar) {
      if (jurnal.id == widget.jurnal.id) {
        return jurnal;
      }
    }
    return widget.jurnal;
  }

  Widget _atribut(String label, String nilai) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(nilai),
        SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Jurnal jurnal = _jurnalTerbaru();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Detail Jurnal'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _atribut('Kelas', jurnal.kelas),
              _atribut('Mata Pelajaran', jurnal.mapel),
              _atribut('Jam Ke-', jurnal.jam.toString()),
              _atribut('Tujuan Pembelajaran', jurnal.tujuanPembelajaran),
              _atribut('Materi / Topik Pembelajaran', jurnal.materiTopikPembelajaran),
              _atribut('Kegiatan Pembelajaran', jurnal.kegiatanPembelajaran),
              _atribut('Dimensi Profil Pelajar Pancasila', jurnal.dimensiProfilPelajarPancasila),
              _atribut('Waktu Dibuat', jurnal.createdAt.toString()),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BuatJurnalPage(jurnal: jurnal),
                      ),
                    );
                  },
                  child: Text('Edit Jurnal Ini'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
