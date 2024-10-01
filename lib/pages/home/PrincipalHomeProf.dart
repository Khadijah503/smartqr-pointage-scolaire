// ignore: file_names
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:smartqr/pages/profil/profilprof.dart';
import 'package:smartqr/pages/servicesProf/historique.dart';
import 'package:smartqr/pages/servicesProf/mes_cours.dart';
import 'package:smartqr/pages/servicesProf/notif.dart';
import 'package:smartqr/pages/servicesProf/stats.dart';

class PrincipalHomePageP extends StatefulWidget {
  const PrincipalHomePageP({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PrincipalHomePagePState createState() => _PrincipalHomePagePState();
}

class _PrincipalHomePagePState extends State<PrincipalHomePageP> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String scannedData = '';
  bool showQRScanner = false;
  String qrDataToGenerate = 'Exemple de QR';

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void _onQRViewCreated(QRViewController qrController) {
    setState(() {
      controller = qrController;
    });

    controller?.scannedDataStream.listen((scanData) {
      setState(() {
        scannedData = scanData.code ?? '';
        showQRScanner = false; // Hide scanner after successful scan
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 350, left: 30),
            child: Column(
              children: [
                // Historique section
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MesCoursPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Mes Cours',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 212, 126, 6)),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/cours.png"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.transparent,
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 241, 229, 207)
                                  .withOpacity(0.8),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Services section
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const StatistiquesProfPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Statistiques',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 212, 126, 6)),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/stats.png"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.transparent,
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 241, 229, 207)
                                  .withOpacity(0.8),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 350, left: 240),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const NotificationsProfPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Notifications',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 212, 126, 6)),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/notif.png"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.transparent,
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 241, 229, 207)
                                  .withOpacity(0.8),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HistoriqueProfPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Historique',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 212, 126, 6)),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/historique.webp"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.transparent,
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 241, 229, 207)
                                  .withOpacity(0.8),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            right: 0,
            top: 20,
            child: Column(
              children: [
                const Text(
                  'Mon Qr Code',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                const SizedBox(
                  height: 5,
                ),
                // QR Code Generator
                if (!showQRScanner)
                  Column(
                    children: [
                      QrImageView(
                        data: qrDataToGenerate,
                        size: 240,
                      ),
                    ],
                  ),

                // QR Code Scanner
                if (showQRScanner)
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.30,
                    width: MediaQuery.of(context).size.height * 0.35,
                    child: QRView(
                      key: qrKey,
                      onQRViewCreated: _onQRViewCreated,
                      overlay: QrScannerOverlayShape(
                        borderColor: const Color.fromARGB(255, 2, 37, 118),
                        borderRadius: 10,
                        borderLength: 20,
                        borderWidth: 10,
                        cutOutSize: MediaQuery.of(context).size.width * 0.7,
                      ),
                    ),
                  ),

                // Display Scanned Data
                if (scannedData.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      'Données scannées: $scannedData',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
          ),

          // Buttons for Generating and Scanning QR Code
          Positioned(
            top: 280,
            left: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 244, 208, 158),
                padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 1),
                minimumSize: const Size(1, 1),
              ),
              onPressed: () {
                setState(() {
                  qrDataToGenerate = 'Bonjour,';
                  showQRScanner = false; // Ensure scanner is hidden
                });
              },
              child: const Text(
                'Générer QR Code',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
          Positioned(
            top: 280,
            right: 40,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 244, 208, 158),
                padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 1),
                minimumSize: const Size(1, 1),
              ),
              onPressed: () {
                setState(() {
                  showQRScanner = true;
                });
              },
              child: const Text(
                'Scanner QR Code',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
