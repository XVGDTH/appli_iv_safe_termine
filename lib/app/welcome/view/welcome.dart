import 'package:appli_iv_save/app/account/view/account.dart';
import 'package:appli_iv_save/app/camera_app/camera.dart';
import 'package:appli_iv_save/app/info_appareil_connectes/view/infos_appareil_connecte.dart';
import 'package:appli_iv_save/app/notification/view/notification.dart';
import 'package:appli_iv_save/app/patient/views/patient.dart';
import 'package:flutter/material.dart';

// import des dependances pour les esp et les apis
import 'package:appli_iv_save/services/api_client.dart';  // 👈 ajoute ce service
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'dart:io';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IV-SAFE',

      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const Welcome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  // notification et envoi du message
  late final ApiClient api;
String? lastMessage;
@override
void initState() {
  super.initState();
  api = ApiClient('http://10.0.2.2:8000'); // <<< base URL de ton API
}
  final List<Map<String, String>> connectedDevicesHeader = [
    {
      'name': 'IVE-SAFE 129747',
      'volume': '10 ml',
      'debit': '1ml/sec',
      'temps': '20min',
      'status': 'Alerte',
    },
    {
      'name': 'IVE-SAFE 129748',
      'volume': '20 ml',
      'debit': '2ml/sec',
      'temps': '30min',
      'status': 'Normal',
    },
  ];

  final List<Map<String, String>> connectedDevices = [
    {
      'name': 'Appareil Perfusion A1',
      'status': 'Critique',
      'description': 'Niveau critique - Intervention requise',
    },
    {
      'name': 'Appareil Perfusion B2',
      'status': 'En cours',
      'description': 'Maintenance en cours',
    },
    {
      'name': 'Appareil Perfusion F6',
      'status': 'Critique',
      'description': 'Alerte batterie faible',
    },
    {
      'name': 'Appareil Perfusion C3',
      'status': 'Terminé',
      'description': 'Fonctionnement normal',
    },
    {
      'name': 'Appareil Perfusion E5',
      'status': 'En cours',
      'description': 'Calibrage en cours',
    },
    {
      'name': 'Appareil Perfusion D4',
      'status': 'Terminé',
      'description': 'Test de connectivité',
    },
  ];
  

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Critique':
      case 'Alerte':
        return Colors.red;
      case 'En cours':
        return Colors.purple;
      case 'Terminé':
      case 'Normal':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // Carte Appareils Connectés - VERSION CORRIGÉE
  Widget _buildConnectedDeviceHeaderCard(Map<String, String> deviceData) {
    Color statusColor = _getStatusColor(deviceData['status']!);

    return Container(
      width: MediaQuery.of(context).size.width * 0.7, // Responsive width
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        color: Colors.white,
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(width: 6, color: statusColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header avec icône et nom
                      Row(
                        children: [
                          const Icon(
                            Icons.laptop_chromebook,
                            color: Colors.black,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              deviceData['name']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                          if (deviceData['status'] == 'Alerte' ||
                              deviceData['status'] == 'Critique')
                            Icon(
                              Icons.warning_amber_rounded,
                              color: statusColor,
                              size: 20,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Informations Volume/Débit en colonnes
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Volume',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  deviceData['volume']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Débit',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  deviceData['debit']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Temps restant
                      Text(
                        'Temps restant: ${deviceData['temps']}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Carte Appareil Enregistré - VERSION OPTIMISÉE
  Widget _buildDeviceCard(String deviceName, String status, String desc) {
    Color statusColor = _getStatusColor(status);
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ConnexionsPage(deviceName: deviceName),
            ),
          );
        },
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 5, color: statusColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: statusColor.withOpacity(0.15),
                        child: Icon(
                          Icons.health_and_safety,
                          color: statusColor,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              deviceName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    status,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: statusColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    desc,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDevicesList() {
    return Column(
      children: connectedDevices.map((device) {
        return _buildDeviceCard(
          device['name']!,
          device['status']!,
          device['description']!,
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,

        backgroundColor: Color(0xFFE6187A),
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'IV-SAFE',

          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Mynotifications()),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Account()),
              );
            },
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const Text(
              //   'Bonjour Dr Bessin,\nRavi de vous revoir sur IV-SFE',
              //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              // ),
              const SizedBox(height: 4),
              const Text(
                'Appareils connectés',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              // Liste horizontale SANS OVERFLOW - VERSION CORRIGÉE
              InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => InfosAppareilConnecte(),
                    ),
                  );
                },
                child: SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: connectedDevicesHeader.length,
                    itemBuilder: (context, index) {
                      return _buildConnectedDeviceHeaderCard(
                        connectedDevicesHeader[index],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Appareils enregistrés',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildDevicesList(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Camera()),
          );
        },
        backgroundColor: Color(0xFFE6187A),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // classe 
  
}

