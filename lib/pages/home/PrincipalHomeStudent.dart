import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:smartqr/pages/peda/peda.dart';
import 'package:smartqr/pages/resto/resto.dart';

class PrincipalHomePage extends StatefulWidget {
  const PrincipalHomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PrincipalHomePageState createState() => _PrincipalHomePageState();
}

class _PrincipalHomePageState extends State<PrincipalHomePage> {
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
          Positioned(
            top: 10,
            left: 20,
            right: 20,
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
                  height: 10,
                ),
                // QR Code Generator
                if (!showQRScanner)
                  Column(
                    children: [
                      QrImageView(
                        data: qrDataToGenerate,
                        size: 250,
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

          // Sections with Images
          const Positioned(
            top: 380,
            left: 20,
            child: Text(
              "Que voulez-vous parcourir ?",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          const Positioned(
            bottom: 125,
            left: 30,
            child: Text(
              "Volet Pédagogique",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Positioned(
            top: 420,
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const PedaPage()));
              },
              child: Container(
                width: 210,
                height: 170,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                  image: AssetImage("assets/images/peda.jpg"),
                  fit: BoxFit.cover,
                )),
              ),
            ),
          ),
          const Positioned(
            bottom: 125,
            right: 40,
            child: Text(
              "Restauration",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Positioned(
            top: 430,
            right: 20,
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const RestoPage()));
              },
              child: Container(
                width: 140,
                height: 160,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                  image: AssetImage("assets/images/resto.png"),
                  fit: BoxFit.cover,
                )),
              ),
            ),
          ),

          // Buttons for Generating and Scanning QR Code
          Positioned(
            top: 300,
            left: 10,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 250, 252, 252),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                minimumSize: const Size(5, 5),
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
            top: 300,
            right: 10,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 250, 252, 252),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                minimumSize: const Size(5, 5),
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
