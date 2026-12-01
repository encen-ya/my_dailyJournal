import 'package:flutter/material.dart';
import 'package:mydj/components/media_selector.dart';
import 'package:mydj/data/data_provider.dart';
import 'package:mydj/data/jurnal.dart';
import 'package:provider/provider.dart';

class BuatJurnalPage extends StatefulWidget {
  // Kalau null -> mode tambah jurnal baru.
  // Kalau ada isinya -> mode edit jurnal yang sudah ada.
  final Jurnal? jurnal;
  const BuatJurnalPage({super.key, this.jurnal});

  String get title => jurnal == null ? 'Buat Jurnal' : 'Edit Jurnal';

  @override
  State<BuatJurnalPage> createState() => _BuatJurnalPageState();
}

class _BuatJurnalPageState extends State<BuatJurnalPage> {
  String kelas = '';
  String mapel = '';
  int jamKe = 0;
  String tujuanPembelajaran = '';
  String materiTopikPembelajaran = '';
  String kegiatanPembelajaran = '';
  String dimensiProfilPelajarPancasila = '';

  final TextEditingController _kelasController = TextEditingController();
  final TextEditingController _mapelController = TextEditingController();
  final TextEditingController _tujuanController = TextEditingController();
  final TextEditingController _materiController = TextEditingController();
  final TextEditingController _kegiatanController = TextEditingController();
  final TextEditingController _dimensiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Pre-fill: kalau sedang mengedit, isi semua field dengan data jurnal.
    final Jurnal? jurnal = widget.jurnal;
    if (jurnal != null) {
      kelas = jurnal.kelas;
      mapel = jurnal.mapel;
      jamKe = jurnal.jam;
      tujuanPembelajaran = jurnal.tujuanPembelajaran;
      materiTopikPembelajaran = jurnal.materiTopikPembelajaran;
      kegiatanPembelajaran = jurnal.kegiatanPembelajaran;
      dimensiProfilPelajarPancasila = jurnal.dimensiProfilPelajarPancasila;

      _kelasController.text = jurnal.kelas;
      _mapelController.text = jurnal.mapel;
      _tujuanController.text = jurnal.tujuanPembelajaran;
      _materiController.text = jurnal.materiTopikPembelajaran;
      _kegiatanController.text = jurnal.kegiatanPembelajaran;
      _dimensiController.text = jurnal.dimensiProfilPelajarPancasila;
    }
  }

  @override
  void dispose() {
    _kelasController.dispose();
    _mapelController.dispose();
    _tujuanController.dispose();
    _materiController.dispose();
    _kegiatanController.dispose();
    _dimensiController.dispose();
    super.dispose();
  }

  Widget _textArea(String label, String hint, TextEditingController controller,
  void Function(String text) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        SizedBox(height: 10),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: hint
          ),
          maxLines: 4,
          onChanged: onChanged,
        ),
      ],
    );
  }


  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kelas'),
            SizedBox(height: 10),
            TextField(
              controller: _kelasController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Masukkan Kelas',
              ),
              onChanged: (value) => {setState(() {
                kelas = value;
              })
              },
            ),
            SizedBox(height: 10),
            Text('Nama Mapel'),
            SizedBox(height: 10),
            TextField(
              controller: _mapelController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Masukkan Nama Mapel',
              ),
              onChanged: (value) => {setState(() {
                mapel = value;
              })},
            ),
            SizedBox(height: 10),
            Text('Jam Ke-'),
            SizedBox(height: 10),
            DropdownButtonFormField<int>(
              initialValue: jamKe == 0 ? null : jamKe,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Pilih Jam',
              ),
              items: [
                DropdownMenuItem(value: 1, child: Text('1')),
                DropdownMenuItem(value: 2, child: Text('2')),
                DropdownMenuItem(value: 3, child: Text('3')),
                DropdownMenuItem(value: 4, child: Text('4')),
                DropdownMenuItem(value: 5, child: Text('5')),
                DropdownMenuItem(value: 6, child: Text('6')),
                DropdownMenuItem(value: 7, child: Text('7')),
                DropdownMenuItem(value: 8, child: Text('8')),
              ],
              onChanged: (value) => {setState(() {
                jamKe = value!;
              })},
              ),
            SizedBox(height: 10),
            _textArea('Tujuan Pembelajaran', 'Masukkan Tujuan Pembelajaran', _tujuanController, (text)
            {tujuanPembelajaran = text;}),
            SizedBox(height: 10),
            _textArea('Materi/Topik Pembelajaran', 'Masukkan Materi/Topik Pembelajaran', _materiController, (text)
            {materiTopikPembelajaran = text;}),
            SizedBox(height: 10),
            _textArea('Kegiatan Pembelajaran', 'Masukkan Kegiatan Pembelajaran', _kegiatanController, (text)
            {kegiatanPembelajaran = text;}),
            SizedBox(height: 10),
            _textArea('Dimensi Profil Pelajar Pancasila', 'Tuliskan Dimensi Profil Pelajar Pancasila', _dimensiController, (text)
            {dimensiProfilPelajarPancasila = text;}),

            SizedBox(height: 10),
            Text('Foto Kegiatan'),
            SizedBox(height: 10),
            MediaSelector(),
            SizedBox(height: 10),
            Text('Video kegiatan'),
            SizedBox(height: 10),
            MediaSelector(mediaType: MediaType.video),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,//lebar maksimal > double.infinity
              child: 
              ElevatedButton(onPressed: () => {_saveJurnal(context)}, child: Text('Simpan'))//sized box bisa di kasih child
            )
          ],
          ),
        ),
      ), 
    ); 
  }
  Future<void> _saveJurnal(BuildContext context) async
  {
    DataProvider provider = context.read<DataProvider>();

    if (widget.jurnal == null)
    {
      // Tambah jurnal baru.
      Jurnal jurnal = Jurnal(
        kelas: kelas,
        mapel: mapel,
        jam: jamKe,
        tujuanPembelajaran: tujuanPembelajaran,
        materiTopikPembelajaran: materiTopikPembelajaran,
        kegiatanPembelajaran: kegiatanPembelajaran,
        dimensiProfilPelajarPancasila: dimensiProfilPelajarPancasila,
      );
      await provider.tambahJurnal(jurnal);
    }
    else
    {
      // Update jurnal yang sudah ada.
      widget.jurnal!.kelas = kelas;
      widget.jurnal!.mapel = mapel;
      widget.jurnal!.jam = jamKe;
      widget.jurnal!.tujuanPembelajaran = tujuanPembelajaran;
      widget.jurnal!.materiTopikPembelajaran = materiTopikPembelajaran;
      widget.jurnal!.kegiatanPembelajaran = kegiatanPembelajaran;
      widget.jurnal!.dimensiProfilPelajarPancasila = dimensiProfilPelajarPancasila;
      await provider.ubahJurnal(widget.jurnal!);
    }

    // BuildContext dipakai setelah operasi async, jadi harus dicek dulu
    if (context.mounted)
    {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jurnal berhasil disimpan')),
      );
      // Kalau sedang edit, kembali ke halaman detail.
      if (widget.jurnal != null)
      {
        Navigator.pop(context);
      }
    }
  }
}
