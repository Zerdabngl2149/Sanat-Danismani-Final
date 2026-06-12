import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:url_launcher/url_launcher.dart';
import 'kamera_ekrani.dart';

void main() {
  runApp(const SanatDanismaniApp());
}

class SanatDanismaniApp extends StatelessWidget {
  const SanatDanismaniApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sanat Danışmanı',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF5F5FA),
      ),
      home: const AnaGezinmeEkrani(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// --- ALT MENÜ VE SAYFA GEÇİŞLERİ ---
class AnaGezinmeEkrani extends StatefulWidget {
  const AnaGezinmeEkrani({Key? key}) : super(key: key);

  @override
  State<AnaGezinmeEkrani> createState() => _AnaGezinmeEkraniState();
}

class _AnaGezinmeEkraniState extends State<AnaGezinmeEkrani> {
  int _seciliSayfaIndex = 0;

  final List<Widget> _sayfalar = [
    const AnaSayfaIcerik(),
    const TakvimEkrani(),
    const ProfilEkrani(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _sayfalar[_seciliSayfaIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _seciliSayfaIndex,
        onTap: (index) => setState(() => _seciliSayfaIndex = index),
        backgroundColor: Colors.white,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'ANA SAYFA'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'TAKVİM',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'PROFİL'),
        ],
      ),
    );
  }
}

// --- 1. ANA SAYFA ---
class AnaSayfaIcerik extends StatelessWidget {
  const AnaSayfaIcerik({Key? key}) : super(key: key);

  Widget _buildEmojiItem(String emoji, String duygu, BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => OneriEkrani(duygu: duygu)),
          );
        },
        child: Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            color: Color(0xFFFFECB3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 28)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sanat Danışmanı',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF8A2BE2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Merhaba, Zerda',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Sana hangi eserle eşlik edelim?',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.person_pin_circle, size: 50, color: Colors.yellow),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: TextButton.icon(
                onPressed: () async {
                  final sonuc = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const KameraEkrani()),
                  );
                  if (sonuc != null && context.mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OneriEkrani(duygu: sonuc),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.camera_alt, color: Colors.deepPurple),
                label: const Text(
                  'Kamerayla Yüzümü Analiz Et',
                  style: TextStyle(color: Colors.deepPurple),
                ),
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFF8A2BE2).withOpacity(0.1),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Bugün Nasıl Hissediyorsun?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF8A2BE2),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildEmojiItem('😒', 'Kızgın', context),
                  _buildEmojiItem('😔', 'Mutsuz', context),
                  _buildEmojiItem('😐', 'Nötr', context),
                  _buildEmojiItem('😊', 'Mutlu', context),
                  _buildEmojiItem('😍', 'Aşık', context),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Günün Sözü',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF8A2BE2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '“İçinde yaşadığımız yüzyıl,\nkelimelerin anlamını kaybettiği\nbir yüzyıldır. Bazen\nsığınabileceğimiz tek yer, eski\nbir kitabın sayfalarıdır.”\n— Zülfü Livaneli',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 2. ÖNERİ EKRANI (RADARLI) ---
class OneriEkrani extends StatefulWidget {
  final String duygu;
  const OneriEkrani({Key? key, required this.duygu}) : super(key: key);

  @override
  State<OneriEkrani> createState() => _OneriEkraniState();
}

class _OneriEkraniState extends State<OneriEkrani>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  CameraController? _kameraController;
  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(enableClassification: true),
  );
  Timer? _gozTaramaZamanlayici;
  bool _kameraHazir = false;
  bool _analizEdiliyor = false;

  final Map<String, String> _filmLinkleri = {
    'Joker': 'https://www.youtube.com/watch?v=t433PEQGErc',
    'Schindler\'in Listesi': 'https://www.youtube.com/watch?v=gG22XNhtnoY',
    'Interstellar': 'https://www.youtube.com/watch?v=zSWdZVtXT7E',
    'La La Land': 'https://www.youtube.com/watch?v=0pdqf4P9MB8',
    'The Notebook': 'https://www.youtube.com/watch?v=FC6biTjEyZw',
  };

  final Map<String, String> _muzikAramaSorgulari = {
    'Sert Rock Ritimleri': 'Guns N Roses Sweet Child O Mine',
    'Müslüm Gürses - Affet': 'Müslüm Gürses Affet',
    'Duman - Belki Alışman Lazım': 'Duman Belki Alışman Lazım',
    'Athena - Her Şey Güzel Olacak': 'Athena Her Şey Güzel Olacak',
    'Romantik Fon Müzikleri': 'Romantic background music instrumental',
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) _arkaPlanKamerasiniBaslat();
    });
  }

  Future<void> _arkaPlanKamerasiniBaslat() async {
    try {
      final kameralar = await availableCameras();

      // ÖN KAMERAYI ZORLAYAN GÜÇLÜ FİLTRE
      final onKamera = kameralar.firstWhere(
        (k) => k.lensDirection == CameraLensDirection.front,
        orElse: () => kameralar.lastWhere(
          (k) => k.lensDirection == CameraLensDirection.front,
          orElse: () => kameralar.first,
        ),
      );

      _kameraController = CameraController(
        onKamera,
        ResolutionPreset.low,
        enableAudio: false,
      );
      await _kameraController!.initialize();
      if (mounted) {
        setState(() => _kameraHazir = true);
        _gozTaramaZamanlayici = Timer.periodic(
          const Duration(milliseconds: 1000),
          (timer) {
            _gozleriKontrolEt();
          },
        );
      }
    } catch (e) {
      debugPrint("Kamera başlatılamadı: $e");
    }
  }

  Future<void> _gozleriKontrolEt() async {
    if (_analizEdiliyor ||
        _kameraController == null ||
        !_kameraController!.value.isInitialized)
      return;
    _analizEdiliyor = true;
    try {
      final image = await _kameraController!.takePicture();
      final faces = await _faceDetector.processImage(
        InputImage.fromFilePath(image.path),
      );
      for (Face face in faces) {
        if (face.leftEyeOpenProbability != null &&
            face.rightEyeOpenProbability != null) {
          if (face.leftEyeOpenProbability! < 0.40 &&
              face.rightEyeOpenProbability! < 0.40) {
            _sayfayiGozKirpmaylaDegistir();
            break;
          }
        }
      }
    } catch (e) {
      debugPrint("Göz tarama hatası");
    } finally {
      _analizEdiliyor = false;
    }
  }

  void _sayfayiGozKirpmaylaDegistir() {
    if (mounted) {
      SystemSound.play(SystemSoundType.click);
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Göz hareketi algılandı, sayfa değiştiriliyor...'),
          duration: Duration(milliseconds: 1000),
        ),
      );
      _tabController.animateTo((_tabController.index + 1) % 3);
    }
  }

  @override
  void dispose() {
    _gozTaramaZamanlayici?.cancel();
    _kameraController?.dispose();
    _faceDetector.close();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _medyayiOynat(
    BuildContext context,
    String isim,
    String tur,
  ) async {
    Uri url;
    if (tur == 'film') {
      String urlStr = _filmLinkleri[isim] ?? 'https://www.youtube.com';
      url = Uri.parse(urlStr);
    } else {
      String sorgu = _muzikAramaSorgulari[isim] ?? isim;
      url = Uri.parse(
        'https://m.youtube.com/results?search_query=${Uri.encodeComponent(sorgu)}',
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Medya yükleniyor...'),
        duration: Duration(seconds: 1),
      ),
    );
    if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
      debugPrint('Bağlantı açılamadı');
    }
  }

  @override
  Widget build(BuildContext context) {
    String kitap = 'Bilinmeyen Kitap';
    String film = 'Inception';
    String muzik = 'Günün Melodisi';
    String kitapKapakYolu = '';

    if (widget.duygu == 'Kızgın') {
      kitap = 'Yeraltından Notlar';
      film = 'Joker';
      muzik = 'Sert Rock Ritimleri';
      kitapKapakYolu = 'assets/yeraltindan_notlar.jpeg';
    } else if (widget.duygu == 'Mutsuz') {
      kitap = 'Serenad';
      film = 'Schindler\'in Listesi';
      muzik = 'Müslüm Gürses - Affet';
      kitapKapakYolu = 'assets/serenad.jpeg';
    } else if (widget.duygu == 'Nötr') {
      kitap = 'Kuyucaklı Yusuf';
      film = 'Interstellar';
      muzik = 'Duman - Belki Alışman Lazım';
      kitapKapakYolu = 'assets/kuyucakli_yusuf.png';
    } else if (widget.duygu == 'Mutlu') {
      kitap = 'Simyacı';
      film = 'La La Land';
      muzik = 'Athena - Her Şey Güzel Olacak';
      kitapKapakYolu = 'assets/simyaci..jpg';
    } else if (widget.duygu == 'Aşık') {
      kitap = 'Gurur ve Önyargı';
      film = 'The Notebook';
      muzik = 'Romantik Fon Müzikleri';
      kitapKapakYolu = 'assets/gurur_ve_onyargi.png';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.duygu} Modu Önerileri'),
        backgroundColor: const Color(0xFF8A2BE2),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.yellow,
          tabs: const [
            Tab(icon: Icon(Icons.book), text: 'KİTAP'),
            Tab(icon: Icon(Icons.movie), text: 'FİLM'),
            Tab(icon: Icon(Icons.music_note), text: 'MÜZİK'),
          ],
        ),
      ),
      body: Stack(
        children: [
          TabBarView(
            controller: _tabController,
            children: [
              _buildTabIcerik(
                context,
                'Günün Kitap Önerisi',
                kitap,
                'Detayları Gör',
                'kitap',
                kitapKapakYolu,
              ),
              _buildTabIcerik(
                context,
                'Günün Film Önerisi',
                film,
                'Fragmanı İzle',
                'film',
                null,
              ),
              _buildTabIcerik(
                context,
                'Günün Müzik Önerisi',
                muzik,
                'Müziği Dinle',
                'muzik',
                null,
              ),
            ],
          ),
          if (_kameraHazir && _kameraController != null)
            Positioned(
              bottom: 20,
              right: 20,
              child: Container(
                width: 90,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.yellow, width: 3),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CameraPreview(_kameraController!),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTabIcerik(
    BuildContext context,
    String baslik,
    String isim,
    String butonYazi,
    String tur,
    String? assetYolu,
  ) {
    bool kitapMi = tur == 'kitap';
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              baslik,
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              isim,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Container(
              width: 180,
              height: 260,
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.deepPurple),
              ),
              child: kitapMi && assetYolu != null && assetYolu.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        assetYolu,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.broken_image,
                              size: 80,
                              color: Colors.grey,
                            ),
                      ),
                    )
                  : Icon(
                      kitapMi
                          ? Icons.menu_book
                          : (tur == 'film'
                                ? Icons.play_circle_filled
                                : Icons.music_note),
                      size: 80,
                      color: Colors.deepPurple,
                    ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                if (kitapMi) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetayEkrani(kitapAdi: isim, kapakYolu: assetYolu),
                    ),
                  );
                } else {
                  _medyayiOynat(context, isim, tur);
                }
              },
              icon: Icon(kitapMi ? Icons.arrow_forward : Icons.play_arrow),
              label: Text(butonYazi, style: const TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8A2BE2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 3. DETAY EKRANI ---
class DetayEkrani extends StatelessWidget {
  final String kitapAdi;
  final String? kapakYolu;
  const DetayEkrani({Key? key, required this.kitapAdi, this.kapakYolu})
    : super(key: key);

  final Map<String, String> _kitapAramaSorgulari = const {
    'Yeraltından Notlar': 'Yeraltından Notlar sesli kitap tam',
    'Serenad': 'Serenad Zülfü Livaneli sesli kitap',
    'Kuyucaklı Yusuf': 'Kuyucaklı Yusuf sesli kitap Sabahattin Ali',
    'Simyacı': 'Simyacı sesli kitap Paulo Coelho',
    'Gurur ve Önyargı': 'Gurur ve Önyargı sesli kitap',
  };

  Future<void> _sesliKitabiOynat(BuildContext context) async {
    String sorgu = _kitapAramaSorgulari[kitapAdi] ?? '$kitapAdi sesli kitap';
    final Uri url = Uri.parse(
      'https://m.youtube.com/results?search_query=${Uri.encodeComponent(sorgu)}',
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sesli kitap aranıyor...'),
        duration: Duration(seconds: 1),
      ),
    );
    if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
      debugPrint('Bağlantı açılamadı');
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, String>> kitapVeriTabani = {
      'Yeraltından Notlar': {
        'ozet':
            'St. Petersburg\'da izbe bir odada yaşayan, toplumdan tamamen soyutlanmış, isyankar ve huzursuz bir memurun iç hesaplaşmalarına odaklanır...',
        'yazar': 'Fyodor Dostoyevski (1821 - 1881)',
        'alinti':
            '• "Her şeyin fazlasının, hatta zekanın bile fazlasının bir hastalık olduğuna yemin edebilirim."',
      },
      'Serenad': {
        'ozet':
            'İstanbul Üniversitesi\'nde çalışan Maya Duran\'ın hayatı, şehre gelen yaşlı Alman profesör Maximilian Wagner ile tanışmasıyla tamamen değişir...',
        'yazar': 'Zülfü Livaneli (1946 - ...)',
        'alinti': '• "Her şey silinip gidiyor, geriye sadece aşk kalıyor."',
      },
      'Kuyucaklı Yusuf': {
        'ozet':
            '1903 yılında ailesi eşkıyalar tarafından öldürülen ve kimsesiz kalan Yusuf, Kaymakam Salahattin Bey tarafından evlatlık alınarak Edremit\'e getirilir...',
        'yazar': 'Sabahattin Ali (1907 - 1948)',
        'alinti': '• "İnsan her şeye alışan bir mahluktur."',
      },
      'Simyacı': {
        'ozet':
            'Endülüslü çoban Santiago\'nun, rüyalarında gördüğü hazineyi bulmak için İspanya\'dan Mısır piramitlerine uzanan masalsı yolculuğunu anlatır...',
        'yazar': 'Paulo Coelho (1947 - ...)',
        'alinti':
            '• "Bir şeyi gerçekten istediğinde, bütün evren onu gerçekleştirmen için işbirliği yapar."',
      },
      'Gurur ve Önyargı': {
        'ozet':
            '19. yüzyıl İngiltere\'sinde taşra hayatında, Bennet ailesinin beş kızından biri olan zeki ve bağımsız Elizabeth Bennet ile gururlu, soylu ve zengin Bay Darcy arasındaki çatışmalı aşkı merkezine alır...',
        'yazar': 'Jane Austen (1775 - 1817)',
        'alinti': '• "Kibir ve gurur tamamen farklı şeylerdir."',
      },
    };

    final ozet = kitapVeriTabani[kitapAdi]?['ozet'] ?? '[Özet Bilgisi Yok]';
    final yazar = kitapVeriTabani[kitapAdi]?['yazar'] ?? '[Yazar Bilgisi Yok]';
    final alinti = kitapVeriTabani[kitapAdi]?['alinti'] ?? '[Alıntı Yok]';

    return Scaffold(
      appBar: AppBar(
        title: Text(kitapAdi),
        backgroundColor: const Color(0xFF8A2BE2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (kapakYolu != null && kapakYolu!.isNotEmpty)
              Center(
                child: Container(
                  width: 150,
                  height: 220,
                  margin: const EdgeInsets.only(bottom: 25),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(kapakYolu!, fit: BoxFit.cover),
                  ),
                ),
              ),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () => _sesliKitabiOynat(context),
                icon: const Icon(Icons.headphones, size: 28),
                label: const Text(
                  'Kitabı Sesli Dinle',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            _buildDetayKutusu(context, 'Kitap Özeli', ozet, Icons.auto_stories),
            _buildDetayKutusu(context, 'Yazar Hakkında', yazar, Icons.person),
            _buildDetayKutusu(
              context,
              'Öne Çıkan Alıntılar',
              alinti,
              Icons.format_quote,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetayKutusu(
    BuildContext context,
    String baslik,
    String icerik,
    IconData ikon,
  ) {
    return InkWell(
      onTap: () => showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(baslik),
          content: SingleChildScrollView(child: Text(icerik)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kapat'),
            ),
          ],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.deepPurple.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(ikon, color: Colors.deepPurple, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                baslik,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.deepPurple,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}

// --- 4. TAKVİM EKRANI ---
class TakvimEkrani extends StatelessWidget {
  const TakvimEkrani({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Aktivite Geçmişi',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildGecmisKarti(
            '15 Mayıs 2026',
            'Serenad okundu.',
            'Mutsuz',
            Icons.menu_book,
          ),
          _buildGecmisKarti(
            '16 Mayıs 2026',
            'La La Land izlendi.',
            'Mutlu',
            Icons.movie,
          ),
          _buildGecmisKarti(
            '18 Mayıs 2026',
            'Sakin Piyano Ezgileri dinlendi.',
            'Nötr',
            Icons.music_note,
          ),
        ],
      ),
    );
  }

  Widget _buildGecmisKarti(
    String tarih,
    String aktivite,
    String duygu,
    IconData ikon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple.withOpacity(0.1),
          child: Icon(ikon, color: Colors.deepPurple),
        ),
        title: Text(
          aktivite,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('$tarih • Hissiyat: $duygu'),
      ),
    );
  }
}

// --- 5. PROFİL EKRANI ---
class ProfilEkrani extends StatelessWidget {
  const ProfilEkrani({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilim', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF8A2BE2),
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                labelText: 'Adınız ve Soyadınız',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: 'E-Posta Adresiniz',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bilgiler kaydedildi!')),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8A2BE2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Bilgileri Kaydet',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
