import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mydj/data/data_provider.dart';
import 'package:mydj/data/jurnal.dart';
import 'package:mydj/pages/buat_jurnal_page.dart';
import 'package:mydj/pages/detail_jurnal_page.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('DetailJurnalPage menampilkan atribut jurnal dan tombol edit',
      (WidgetTester tester) async {
    final Jurnal jurnal = Jurnal(
      id: 1,
      kelas: '3A',
      mapel: 'Bahasa Indonesia',
      jam: 2,
      tujuanPembelajaran: 'Tujuan',
      materiTopikPembelajaran: 'Materi',
      kegiatanPembelajaran: 'Kegiatan',
      dimensiProfilPelajarPancasila: 'Mandiri',
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => DataProvider(),
        child: MaterialApp(home: DetailJurnalPage(jurnal: jurnal)),
      ),
    );

    expect(find.text('Kelas'), findsOneWidget);
    expect(find.text('3A'), findsOneWidget);
    expect(find.text('Mata Pelajaran'), findsOneWidget);
    expect(find.text('Jam Ke-'), findsOneWidget);
    expect(find.text('Tujuan Pembelajaran'), findsOneWidget);
    expect(find.text('Materi / Topik Pembelajaran'), findsOneWidget);
    expect(find.text('Kegiatan Pembelajaran'), findsOneWidget);
    expect(find.text('Dimensi Profil Pelajar Pancasila'), findsOneWidget);
    expect(find.text('Waktu Dibuat'), findsOneWidget);
    expect(find.text('Edit Jurnal Ini'), findsOneWidget);
  });

  testWidgets('BuatJurnalPage terisi otomatis saat mengedit jurnal',
      (WidgetTester tester) async {
    final Jurnal jurnal = Jurnal(
      id: 1,
      kelas: '3A',
      mapel: 'Bahasa Indonesia',
      jam: 2,
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => DataProvider(),
        child: MaterialApp(home: BuatJurnalPage(jurnal: jurnal)),
      ),
    );

    expect(find.text('Edit Jurnal'), findsOneWidget);
    expect(find.text('3A'), findsOneWidget);
    expect(find.text('Bahasa Indonesia'), findsOneWidget);
  });
}
