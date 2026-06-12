import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class KameraEkrani extends StatefulWidget {
  const KameraEkrani({super.key});

  @override
  State<KameraEkrani> createState() => _KameraEkraniState();
}

class _KameraEkraniState extends State<KameraEkrani> {
  CameraController? controller;
  bool hazir = false;

  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(enableClassification: true),
  );

  @override
  void initState() {
    super.initState();
    kameraBaslat();
  }

  Future<void> kameraBaslat() async {
    final kameralar = await availableCameras();

    final onKamera = kameralar.firstWhere(
      (kamera) => kamera.lensDirection == CameraLensDirection.front,
      orElse: () => kameralar.lastWhere(
        (k) => k.lensDirection == CameraLensDirection.front,
        orElse: () => kameralar.first,
      ),
    );

    // ÇÖZÜM BURADA: Emülatör siyah ekran vermesin diye çözünürlük 'low' (düşük) yapıldı.
    // (Gerçek telefonda da yapay zeka düşük çözünürlükte çok daha hızlı çalışır!)
    controller = CameraController(onKamera, ResolutionPreset.low);
    await controller!.initialize();

    if (mounted) {
      setState(() {
        hazir = true;
      });
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    _faceDetector.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!hazir || controller == null || !controller!.value.isInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Colors.deepPurple),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Yüz Analizi", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF8A2BE2),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.black,
              child: CameraPreview(controller!),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Yapay Zeka yüz hatlarını analiz ediyor...'),
                    duration: Duration(seconds: 1),
                  ),
                );

                try {
                  final image = await controller!.takePicture();
                  final inputImage = InputImage.fromFilePath(image.path);

                  final faces = await _faceDetector.processImage(inputImage);
                  String duygu = "Nötr";

                  if (faces.isNotEmpty) {
                    final face = faces.first;
                    if (face.smilingProbability != null) {
                      if (face.smilingProbability! > 0.5) {
                        duygu = "Mutlu";
                      } else {
                        duygu = "Mutsuz";
                      }
                    }
                  }

                  if (context.mounted) {
                    Navigator.pop(context, duygu);
                  }
                } catch (e) {
                  if (context.mounted) Navigator.pop(context, "Nötr");
                }
              },
              icon: const Icon(Icons.face_retouching_natural),
              label: const Text(
                "Duyguyu Analiz Et",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8A2BE2),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
