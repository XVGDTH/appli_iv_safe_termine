import 'package:appli_iv_save/app/info_patient/views/info_patient.dart';
import 'package:flutter/material.dart';

class ConnexionsPage extends StatefulWidget {
  // const ConnexionsPage({super.key});

  final String deviceName;

  const ConnexionsPage({Key? key, required this.deviceName}) : super(key: key);

  @override
  State<ConnexionsPage> createState() => _ConnexionsPageState();
}

class _ConnexionsPageState extends State<ConnexionsPage> {
  // Données simulées
  final List<Map<String, String>> historyData = [
    {'name': 'WINSSOU PACOME', 'time': 'il y a 4h'},
    {'name': 'KONE DATORO YEZOUMA', 'time': 'il y a 5h'},
    {'name': 'BATIONO SALOMON', 'time': 'il y a 30mn'},
    {'name': 'SAVADOGO OUSMANE', 'time': 'il y a 1h'},
    {'name': 'SIMPORE DJAMEL', 'time': 'il y a 5h10min'},
    {'name': 'ZERBO ASSMINE', 'time': 'il y a 5h10min'},
    {'name': 'KAM SAMI', 'time': 'il y a 7h'},
  ];

  @override
  Widget build(BuildContext context) {
    final color1 = Color(0xFFE6187A);
    final color2 = Colors.blue.shade400;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(),
      body: Column(
        children: [
          // Header avec design moderne
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color1, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.25),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Identifiant appareil + icône
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.devices, size: 32, color: color1),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Identifiant de l'appareil",
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          "IV-SAFE 178934",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Informations sur la connexion précédente',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.white38, thickness: 1),
              ],
            ),
          ),

          // Liste scrollable
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              itemCount: historyData.length,
              separatorBuilder: (context, i) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                var d = historyData[idx];
                // Carte stylisée
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PatientInfoPage(deviceName: d['name']!),
                        ),
                      );
                      // Action sur le tap
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Voir détails de  ${d['name']}"),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white,
                            Colors.purple.shade50,
                            Colors.blue.shade50,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueAccent.withOpacity(0.08),
                            spreadRadius: 1,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 14,
                      ),
                      child: Row(
                        children: [
                          // Avatar icon
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: idx % 2 == 0 ? color2 : color1,
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          // Infos
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  d['name'] ?? '',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blueGrey.shade800,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.timer,
                                      size: 16,
                                      color: Colors.grey.shade400,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      "Actif, ${d['time']}",
                                      style: TextStyle(
                                        color: Colors.grey[700],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Status dot & chevron
                          Icon(
                            Icons.chevron_right,
                            color: Colors.purple[400],
                            size: 28,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Petit bouton d'action ergonomique
          // SafeArea(
          //   child: Padding(
          //     padding: const EdgeInsets.only(bottom: 12.0, right: 18.0),
          //     child: Align(
          //       alignment: Alignment.bottomRight,
          //       child: FloatingActionButton.extended(
          //         backgroundColor: Color(0xFFE6187A),
          //         icon: Icon(Icons.add, color: Colors.white),
          //         label: Text('Ajouter'),
          //         onPressed: () {
          //           // Action d'ajout
          //           ScaffoldMessenger.of(context).showSnackBar(
          //             SnackBar(content: Text('Ajout d\'un nouvel utilisateur')),
          //           );
          //         },
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
