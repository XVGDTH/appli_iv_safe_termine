// import 'dart:developer';
// import 'dart:io';

// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
// import 'package:appli_iv_save/services/api_client.dart';
// import 'package:http/http.dart' as http;


// void main() => runApp(const MaterialApp(home: MyHome()));

// class MyHome extends StatelessWidget {
//   const MyHome({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Flutter Demo Home Page')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.of(
//               context,
//             ).push(MaterialPageRoute(builder: (context) => const Scannage()));
//           },
//           child: const Text('Ouvrir Scanner QR'),
//         ),
//       ),
//     );
//   }
// }

// class Scannage extends StatefulWidget {
//   const Scannage({Key? key}) : super(key: key);

//   @override
//   State<Scannage> createState() => _ScannageState();
// }

// class _ScannageState extends State<Scannage> {
//   Barcode? result;
//   QRViewController? controller;
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

//   // Cette méthode gère la pause/reprise de la caméra pour le hot reload
//   @override
//   void reassemble() {
//     super.reassemble();
//     if (Platform.isAndroid) {
//       controller?.pauseCamera();
//     }
//     controller?.resumeCamera();
//   }

//   @override
//   void dispose() {
//     controller?.dispose(); // Toujours bien disposer le controller
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scanner QR Code')),
//       body: Column(
//         children: <Widget>[
//           Expanded(flex: 4, child: _buildQrView(context)),
//           Expanded(
//             flex: 2,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: <Widget>[
//                 if (result != null)
//                   Text(
//                     'Type : ${describeEnum(result!.format)}\n'
//                     'Données : ${result!.code}',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(fontSize: 16),
//                   )
//                 else
//                   const Text('Scannez un code', style: TextStyle(fontSize: 16)),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     ElevatedButton(
//                       onPressed: () async {
//                         await controller?.toggleFlash();
//                         setState(() {});
//                       },
//                       child: FutureBuilder<bool?>(
//                         future: controller?.getFlashStatus(),
//                         builder: (context, snapshot) {
//                           if (snapshot.connectionState ==
//                               ConnectionState.done) {
//                             return Text(
//                               'Flash : ${snapshot.data == true ? "ON" : "OFF"}',
//                             );
//                           } else {
//                             return const Text('Chargement...');
//                           }
//                         },
//                       ),
//                     ),
//                     const SizedBox(width: 20),
//                     ElevatedButton(
//                       onPressed: () async {
//                         await controller?.flipCamera();
//                         setState(() {});
//                       },
//                       child: FutureBuilder<CameraFacing?>(
//                         future: controller?.getCameraInfo(),
//                         builder: (context, snapshot) {
//                           if (snapshot.connectionState ==
//                                   ConnectionState.done &&
//                               snapshot.hasData) {
//                             return Text(
//                               'Caméra : ${describeEnum(snapshot.data!)}',
//                             );
//                           } else {
//                             return const Text('Chargement...');
//                           }
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     ElevatedButton(
//                       onPressed: () async {
//                         await controller?.pauseCamera();
//                       },
//                       child: const Text(
//                         'Pause',
//                         style: TextStyle(fontSize: 18),
//                       ),
//                     ),
//                     const SizedBox(width: 20),
//                     ElevatedButton(
//                       onPressed: () async {
//                         await controller?.resumeCamera();
//                       },
//                       child: const Text(
//                         'Reprendre',
//                         style: TextStyle(fontSize: 18),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQrView(BuildContext context) {
//     var scanArea =
//         (MediaQuery.of(context).size.width < 400 ||
//             MediaQuery.of(context).size.height < 400)
//         ? 150.0
//         : 300.0;
//     return QRView(
//       key: qrKey,
//       onQRViewCreated: _onQRViewCreated,
//       overlay: QrScannerOverlayShape(
//         borderColor: Colors.red,
//         borderRadius: 10,
//         borderLength: 30,
//         borderWidth: 10,
//         cutOutSize: scanArea,
//       ),
//       onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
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



import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:appli_iv_save/services/api_client.dart';
import 'package:http/http.dart' as http;

class Scannage extends StatefulWidget {
  const Scannage({Key? key}) : super(key: key);

  @override
  State<Scannage> createState() => _ScannageState();
}

class _ScannageState extends State<Scannage> {
  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  late final ApiClient api;

  @override
  void initState() {
    super.initState();
    api = ApiClient('http://10.0.2.2:8000'); // <<< mets ton URL API ici
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    }
    controller?.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner QR Code')),
      body: Column(
        children: <Widget>[
          Expanded(flex: 4, child: _buildQrView(context)),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                if (result != null)
                  FutureBuilder(
                    future: _handleToken(result!.code),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Text("Connexion en cours...");
                      } else if (snapshot.hasError) {
                        return Text("Erreur: ${snapshot.error}");
                      } else {
                        return Text(
                          "IV-SAFE connecté : ${snapshot.data}",
                          style: const TextStyle(
                              color: Colors.green, fontWeight: FontWeight.bold),
                        );
                      }
                    },
                  )
                else
                  const Text("Scannez un QR code"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    var scanArea = (MediaQuery.of(context).size.width < 400 ||
            MediaQuery.of(context).size.height < 400)
        ? 150.0
        : 300.0;

    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
        borderColor: Colors.red,
        borderRadius: 10,
        borderLength: 30,
        borderWidth: 10,
        cutOutSize: scanArea,
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result = scanData;
      });
    });
  }

  Future<String> _handleToken(String? raw) async {
    if (raw == null) throw Exception("QR vide");
    final uri = Uri.tryParse(raw);
    final token = uri?.queryParameters['token'] ?? raw;

    final data = await api.claimPairing(token);
    final patient = data['patient'];
    final devices = (data['devices'] as List?) ?? [];
    int ok = devices.where((d) => d['status'] == 'ASSIGNED').length;

    return "${patient['name']} ($ok appareil(s))";
  }
}
