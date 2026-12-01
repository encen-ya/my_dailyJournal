import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TentangAplikasiPage extends StatefulWidget {
  const TentangAplikasiPage({super.key});

  @override
  State<TentangAplikasiPage> createState() => _TentangAplikasiPageState();
}

class _TentangAplikasiPageState extends State<TentangAplikasiPage> {
  final String _url = 'https://example.com';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Tentang Aplikasi'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('MyDJ', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Aplikasi Jurnal Harian Guru', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('Version: 1.0.0+1'),
            SizedBox(height: 10),
            Text('Dibuat oleh: Kreszen Vallentino'),
            SizedBox(height: 10),
            InkWell(
              onTap: () => launchUrl(Uri.parse(_url)),
              child: Text(
                'https://example.com',
                style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
      ),
    );
  }
}