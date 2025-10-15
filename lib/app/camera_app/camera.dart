// import 'dart:developer';
// import 'dart:io';

// import 'package:flutter/foundation.dart'
//     show kIsWeb; // Import nécessaire pour détecter la plateforme web
// import 'package:flutter/material.dart';
// import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

// void main() => runApp(const MaterialApp(home: MyHome()));

// class MyHome extends StatelessWidget {
//   const MyHome({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(title: const Text('Flutter Demo Home Page')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.of(
//               context,
//             ).push(MaterialPageRoute(builder: (context) => const Camera()));
//           },
//           child: const Text('Ouvrir Scanner QR'),
//         ),
//       ),
//     );
//   }
// }

// class Camera extends StatefulWidget {
//   const Camera({Key? key}) : super(key: key);

//   @override
//   State<Camera> createState() => _CameraState();
// }

// class _CameraState extends State<Camera> {
//   Barcode? result;
//   QRViewController? controller;
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

//   @override
//   void reassemble() {
//     super.reassemble();
//     if (!kIsWeb) {
//       if (Platform.isAndroid) {
//         controller?.pauseCamera();
//       }
//       controller?.resumeCamera();
//     }
//     // Ne rien faire sur web car pause/resume non implémentés
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final scanArea =
//         (MediaQuery.of(context).size.width < 400 ||
//             MediaQuery.of(context).size.height < 400)
//         ? 150.0
//         : 235.0;

//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Image.asset(
//               'assets/images/camera.png', // Assurez-vous que ce chemin est correct et ajouté dans pubspec.yaml
//               fit: BoxFit.cover,
//               alignment: Alignment.center,
//             ),
//           ),
//           Positioned.fill(
//             child: Center(
//               child: SizedBox(
//                 width: scanArea,
//                 height: scanArea * 1.6,
//                 child: QRView(
//                   key: qrKey,
//                   overlay: QrScannerOverlayShape(
//                     borderColor: Colors.purpleAccent,
//                     borderRadius: 16,
//                     borderLength: 34,
//                     borderWidth: 8,
//                     cutOutSize: scanArea,
//                   ),
//                   onQRViewCreated: _onQRViewCreated,
//                   onPermissionSet: (ctrl, p) =>
//                       _onPermissionSet(context, ctrl, p),
//                 ),
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Align(
//               alignment: Alignment.topLeft,
//               child: IconButton(
//                 icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
//                 onPressed: () => Navigator.of(context).pop(),
//                 color: Colors.white.withOpacity(0.8),
//                 padding: const EdgeInsets.all(12),
//               ),
//             ),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: const EdgeInsets.only(bottom: 28),
//               child: FloatingActionButton(
//                 onPressed: () async {
//                   if (!kIsWeb) {
//                     await controller?.resumeCamera();
//                   } else {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text(
//                           "Fonction 'reprendre' non supportée sur web",
//                         ),
//                       ),
//                     );
//                   }
//                 },
//                 backgroundColor: Colors.purple,
//                 child: const Icon(
//                   Icons.qr_code_scanner,
//                   color: Colors.white,
//                   size: 30,
//                 ),
//               ),
//             ),
//           ),
//           if (result != null)
//             Align(
//               alignment: Alignment.topCenter,
//               child: Padding(
//                 padding: const EdgeInsets.only(top: 50.0),
//                 child: Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.85),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Text(
//                     'Type : ${result!.format.name}\nDonnées : ${result!.code}',

//                     style: const TextStyle(color: Colors.black87, fontSize: 16),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   void _onQRViewCreated(QRViewController controller) {
//     setState(() {
//       this.controller = controller;
//     });
//     controller.scannedDataStream.listen((scanData) {
//       setState(() {
//         result = scanData;
//       });
//     });
//   }

//   void _onPermissionSet(
//     BuildContext context,
//     QRViewController ctrl,
//     bool permissionGranted,
//   ) {
//     log(
//       '${DateTime.now().toIso8601String()} - Permission caméra : $permissionGranted',
//     );
//     if (!permissionGranted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Permission caméra non accordée')),
//       );
//     }
//   }
// }

import 'package:appli_iv_save/app/scannage/view/scannage.dart';
import 'package:flutter/material.dart';

class Camera extends StatefulWidget {
  const Camera({Key? key}) : super(key: key);

  @override
  State<Camera> createState() => _CameraState();
}

class _CameraState extends State<Camera> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/camera.png', // Assure-toi que ce chemin est correct
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
                onPressed: () => Navigator.of(context).pop(),
                padding: const EdgeInsets.all(12),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: SizedBox(
                width: 60,
                height: 60,
                child: Material(
                  color: Colors.purple, // couleur violette du bouton
                  borderRadius: BorderRadius.circular(30),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Scannage()),
                      );
                    },
                    child: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
