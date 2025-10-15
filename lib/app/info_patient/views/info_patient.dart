import 'dart:async';
import 'package:appli_iv_save/app/carnet/view/carnet.dart';
import 'package:appli_iv_save/app/service/api_service.dart';
import 'package:flutter/material.dart';

class PatientInfoPage extends StatefulWidget {
  final String deviceName;

  const PatientInfoPage({super.key, required this.deviceName});

  @override
  State<PatientInfoPage> createState() => _PatientInfoPageState();
}

Timer? _timer; // raffraichissement a chaque 10 secondes

class _PatientInfoPageState extends State<PatientInfoPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;
  final ApiService api = ApiService();

  Map<String, dynamic> vitals = {};
  // l"etat pour recuperer les données du dispositif
  Map<String, dynamic> dispositif = {};

  Future<void> chargerMesures() async {
    try {
      final result = await api.getPressure();

      setState(() {
        vitals = {
          "serial": result["serial"] ?? "--",
          "temperature": result["temperature"]?.toString() ?? "--",
          "bpm": result["bpm"]?.toString() ?? "--",
          "spo2": result["spo2"]?.toString() ?? "--",
          "batterie": result["batterie"]?.toString() ?? "--",
        };
      });

      // ✅ Snackbar de succès (vert)
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Constantes vitales récupérées ✅"),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erreur: $e"),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  // methodes api dispositif
  // Future<void> chargerDispositif(int id) async {
  //   try {
  //     final result = await api.getDispositif(id);

  //     setState(() {
  //       dispositif = {
  //         "volume_initial": result["volume_initial"]?.toString() ?? "--",
  //         "temps_restant": result["temps_restant"]?.toString() ?? "--",
  //         "debit": result["debit"]?.toString() ?? "--",
  //         "batterie": result["batterie"]?.toString() ?? "--",
  //       };
  //     });
  //   } catch (e) {
  //     debugPrint("Erreur dispositif: $e");
  //   }
  // }

  bool _isLoading = false;

  Future<void> chargerDispositif(int id) async {
    if (_isLoading) return; // évite chevauchements
    _isLoading = true;

    try {
      final result = await api.getDispositif(id);
      setState(() {
        dispositif = {
          "volume_initial": result["volume_initial"]?.toString() ?? "--",
          "temps_restant": result["temps_restant"]?.toString() ?? "--",
          "debit": result["debit"]?.toString() ?? "--",
          "batterie": result["batterie"]?.toString() ?? "--",
        };
      });
    } catch (e) {
      debugPrint("Erreur dispositif: $e");
    } finally {
      _isLoading = false;
    }
  }

  @override
  @override
  // void initState() {
  //   super.initState();
  //   _animationController = AnimationController(
  //     duration: const Duration(seconds: 2),
  //     vsync: this,
  //   );
  //   _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
  //     CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
  //   );
  //   _animationController.forward();
  //   // 🔥 Charger une première fois
  //   chargerMesures();
  //   // 🔥 Recharger toutes les 10 secondes
  //   _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
  //     chargerMesures();
  //   });
  // }
  @override
  // void initState() {
  //   super.initState();
  //   _animationController = AnimationController(
  //     duration: const Duration(seconds: 2),
  //     vsync: this,
  //   );
  //   _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
  //     CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
  //   );
  //   _animationController.forward();
  //   // Charger vitaux + dispositif
  //   chargerMesures();
  //   chargerDispositif(1); // 🔥 ID du dispositif, adapte selon ton besoin
  //   // Recharger toutes les 10s
  //   _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
  //     chargerMesures();
  //     chargerDispositif(1);
  //   });
  //   // chargement des données du dspositifs
  // }
  @override
  void initState() {
    super.initState();

    // 🔹 Initialisation de ton AnimationController
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();

    // 🔹 Chargement initial des données (mesures + dispositif)
    chargerMesures();
    chargerDispositif(1); // ← adapte ici l'ID du dispositif selon ton API

    // 🔹 Lancement du rafraîchissement automatique toutes les 10 secondes
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (!mounted) return; // Empêche les erreurs quand la page est fermée
      try {
        await chargerMesures();
        await chargerDispositif(1);
        setState(() {}); // Force le rafraîchissement visuel
      } catch (e) {
        debugPrint('Erreur lors du rafraîchissement: $e');
      }
    });
  }

  // @override
  // void dispose() {
  //   _animationController.dispose();
  //   super.dispose();
  // }

  @override
  // void dispose() {
  //   _timer?.cancel(); // 🔥 stoppe le timer
  //   _animationController.dispose();
  //   super.dispose();
  //   // dispose pour le dispositif
  //   _animationController.dispose();
  // _timer.cancel(); // 👈 Très important : évite les erreurs si tu changes de page
  // super.dispose();
  // }
  @override
  void dispose() {
    // 🔹 Annule le timer uniquement s’il existe
    _timer?.cancel();

    // 🔹 Libère proprement ton animation
    _animationController.dispose();

    // 🔹 Appelle le dispose parent
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informations du patient',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Appareil: ${widget.deviceName}',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnomalieCard(),
              const SizedBox(height: 20),
              _buildPatientInfoCard(),
              const SizedBox(height: 20),
              _buildPerfusionInfoCard(),
              const SizedBox(height: 20),
              _buildStatisticsSection(),
              const SizedBox(height: 20),
              _buildVitalSignsSection(),
              const SizedBox(height: 30),
              _buildCarnetButton(context),
            ],
          ),
        ),
      ),
    );
  }

  // ======================================================
  // 🔥 cercle dynamique
  // ======================================================
  Widget _buildDynamicCircularStat(
    String title,
    dynamic value,
    int maxValue,
    Color color,
    String unit,
    IconData icon,
  ) {
    double percentage = 0;
    if (value != "--") {
      final v = double.tryParse(value.toString()) ?? 0;
      percentage = (v / maxValue).clamp(0.0, 1.0);
    }

    return Column(
      children: [
        AnimatedBuilder(
          animation: _progressAnimation,
          builder: (context, child) {
            return SizedBox(
              width: 80,
              height: 80,
              child: Stack(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withOpacity(0.1),
                    ),
                  ),
                  Center(
                    child: SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        value: percentage * _progressAnimation.value,
                        strokeWidth: 6,
                        backgroundColor: color.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      "${(percentage * 100).toStringAsFixed(0)}%",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              "$title: $value $unit",
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ],
        ),
      ],
    );
  }

  // ======================================================
  // sections
  // ======================================================
  Widget _buildStatisticsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Signes Vitaux - Temps Réel',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDynamicCircularStat(
                "Température",
                vitals["temperature"],
                50,
                Colors.orange,
                "°C",
                Icons.thermostat,
              ),
              _buildDynamicCircularStat(
                "Pouls",
                vitals["bpm"],
                200,
                Colors.red,
                "bpm",
                Icons.monitor_heart,
              ),
              _buildDynamicCircularStat(
                "SpO2",
                vitals["spo2"],
                100,
                Colors.blue,
                "%",
                Icons.air,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDynamicCircularStat(
                "Batterie",
                vitals["batterie"],
                100,
                Colors.green,
                "%",
                Icons.battery_charging_full,
              ),
              _buildDynamicCircularStat(
                "Device",
                vitals["serial"],
                1,
                Colors.purple,
                "",
                Icons.memory,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalSignsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.monitor_heart, color: Colors.red.shade600, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Signes Vitaux Supplémentaires',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildVitalSignCard(
                  'Température',
                  '${vitals["temperature"] ?? "--"} °C',
                  Icons.thermostat,
                  Colors.orange,
                  'Mesure',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildVitalSignCard(
                  'Pouls',
                  '${vitals["bpm"] ?? "--"} bpm',
                  Icons.monitor_heart,
                  Colors.red,
                  'Mesure',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildVitalSignCard(
                  'SpO2',
                  '${vitals["spo2"] ?? "--"} %',
                  Icons.air,
                  Colors.cyan,
                  'Mesure',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildVitalSignCard(
                  'Batterie',
                  '${vitals["batterie"] ?? "--"} %',
                  Icons.battery_charging_full,
                  Colors.green,
                  'État',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ======================================================
  // cartes d’infos existantes
  // ======================================================
  Widget _buildAnomalieCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFE0E0), width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEBEE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Anomalie détectée',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                Text(
                  'Détails',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.person_outline, color: Colors.blue.shade600, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Informations sur le Patient',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoRow(
            'Température',
            '${vitals["temperature"] ?? "--"} °C',
            Icons.thermostat,
            Colors.orange,
          ),
          _buildInfoRow(
            'Pouls',
            '${vitals["bpm"] ?? "--"} bpm',
            Icons.monitor_heart,
            Colors.red,
          ),
          _buildInfoRow(
            'SpO2',
            '${vitals["spo2"] ?? "--"} %',
            Icons.air,
            Colors.cyan,
          ),
          _buildInfoRow(
            'Batterie',
            '${vitals["batterie"] ?? "--"} %',
            Icons.battery_charging_full,
            Colors.green,
          ),
          _buildInfoRow(
            'Device',
            '${vitals["serial"] ?? "--"}',
            Icons.memory,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  // Widget _buildPerfusionInfoCard() {
  //   return Container(
  //     width: double.infinity,
  //     padding: const EdgeInsets.all(20),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.05),
  //           blurRadius: 10,
  //           offset: const Offset(0, 2),
  //         ),
  //       ],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           children: [
  //             Icon(
  //               Icons.local_hospital,
  //               color: Colors.green.shade600,
  //               size: 24,
  //             ),
  //             const SizedBox(width: 8),
  //             const Text(
  //               'Perfusion',
  //               style: TextStyle(
  //                 fontSize: 18,
  //                 fontWeight: FontWeight.bold,
  //                 color: Colors.black87,
  //               ),
  //             ),
  //           ],
  //         ),
  //         const SizedBox(height: 16),
  //         _buildInfoRow(
  //           'Volume initial',
  //           '200ml',
  //           Icons.water_drop,
  //           Colors.blue,
  //         ),
  //         _buildInfoRow('Temps_restant', '5h', Icons.schedule, Colors.purple),
  //         _buildInfoRow('Débit courant', '5ml/10min', Icons.speed, Colors.teal),
  //         //
  //         _buildInfoRow(
  //           'Batterie',
  //           '5ml/100',
  //           Icons.battery_charging_full,
  //           Colors.teal,
  //         ),
  //       ],
  //     ),
  //   );
  // }
  // affichages des données recuperer
  Widget _buildPerfusionInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_hospital,
                color: Colors.green.shade600,
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'Perfusion',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ✅ Données dynamiques récupérées via l’API “dispositif”
          _buildInfoRow(
            'Volume initial',
            '${dispositif["volume_initial"] ?? "--"} ml',
            Icons.water_drop,
            Colors.blue,
          ),
          _buildInfoRow(
            'Temps restant',
            '${dispositif["temps_restant"] ?? "--"} h',
            Icons.schedule,
            Colors.purple,
          ),

          // _buildInfoRow(
          //   'Débit courant',
          //   '${dispositif["debit"] ?? "--"}',
          //   Icons.speed,
          //   Colors.teal,
          // ),
          _buildInfoRow(
            'Débit courant',
            '${dispositif["debit_courant"] ?? "--"} ml/min',
            Icons.speed,
            Colors.teal,
          ),

          _buildInfoRow(
            'Batterie',
            '${dispositif["batterie"] ?? "--"} %',
            Icons.battery_charging_full,
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarnetButton(BuildContext context) {
    return Center(
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        splashColor: Colors.greenAccent,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MedicalForm()),
          );
        },
        child: Column(
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.health_and_safety,
                color: Colors.white,
                size: 45,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Carnet Patient",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalSignCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String status,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            status,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
