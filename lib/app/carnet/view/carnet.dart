// import 'package:flutter/material.dart';

// class Carnet extends StatefulWidget {
//   const Carnet({super.key});

//   @override
//   State<Carnet> createState() => _CarnetState();
// }

// class _CarnetState extends State<Carnet> {
//   final _formKey = GlobalKey<FormState>();

//   // Champs des constantes
//   String temperature = "";
//   String pouls = "";
//   String tension = "";
//   String frequence = "";

//   // Observations
//   String alimentation = "";
//   String selles = "";
//   String urine = "";
//   String vomissements = "";

//   // Antécédents
//   String antecedents = "";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Carnet de Santé"),
//         backgroundColor: Colors.green,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text("Constantes Vitales",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

//               _buildTextField("Température (°C)", (v) => temperature = v),
//               _buildTextField("Pouls (bpm)", (v) => pouls = v),
//               _buildTextField("Tension artérielle", (v) => tension = v),
//               _buildTextField("Fréquence respiratoire (c/min)", (v) => frequence = v),

//               const SizedBox(height: 20),
//               const Text("Observations Cliniques",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

//               _buildTextField("Alimentation", (v) => alimentation = v),
//               _buildTextField("Selles", (v) => selles = v),
//               _buildTextField("Concentration urine", (v) => urine = v),
//               _buildTextField("Vomissements", (v) => vomissements = v),

//               const SizedBox(height: 20),
//               const Text("Antécédents Médicaux",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               _buildTextField("Antécédents", (v) => antecedents = v, maxLines: 3),

//               const SizedBox(height: 30),
//               Center(
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   ),
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       _formKey.currentState!.save();
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text("Données sauvegardées ✅")),
//                       );
//                       // TODO: envoyer au serveur et stocker localement
//                     }
//                   },
//                   icon: const Icon(Icons.save),
//                   label: const Text("Enregistrer"),
//                 ),
//               ),

//               const SizedBox(height: 20),
//               Center(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     ElevatedButton.icon(
//                       onPressed: () {
//                         // TODO: Exporter en PDF
//                       },
//                       icon: const Icon(Icons.picture_as_pdf),
//                       label: const Text("Exporter PDF"),
//                     ),
//                     ElevatedButton.icon(
//                       onPressed: () {
//                         // TODO: Exporter en Excel
//                       },
//                       icon: const Icon(Icons.table_chart),
//                       label: const Text("Exporter Excel"),
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(String label, Function(String) onSaved, {int maxLines = 1}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextFormField(
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//         maxLines: maxLines,
//         validator: (v) => v == null || v.isEmpty ? "Champ requis" : null,
//         onSaved: (v) => onSaved(v!),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class MedicalForm extends StatefulWidget {
  const MedicalForm({super.key});

  @override
  State<MedicalForm> createState() => _MedicalFormState();
}

class _MedicalFormState extends State<MedicalForm> {
  final _formKey = GlobalKey<FormState>();

  // Données
  String nomPatient = "";
  String adresse = "";
  String telephone = "";
  String email = "";
  String symptomes = "";
  String antecedentsRecents = "";
  String diagnostic = "";
  String instructionsSoin = "";
  String temperature = "";
  String poids = "";
  String tension = "";
  String activite = "";

  // Couleur dégradée inspirée du bouton
  final Gradient ivSafeGradient = const LinearGradient(
    colors: [Color(0xff2563eb), Color(0xffec4899)], // bleu -> rose
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8fafc),
      appBar: AppBar(
        title: const Text("IV-SAFE | Medical Form"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: ivSafeGradient),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildSection("Patient Information", [
                _buildRowFields(
                  "Nom Patient",
                  (v) => nomPatient = v,
                  "Adresse",
                  (v) => adresse = v,
                ),
                _buildRowFields(
                  "Telephone",
                  (v) => telephone = v,
                  "Email",
                  (v) => email = v,
                ),
              ]),

              _buildSection("Antécédant Medicaux", [
                _buildTextField("Symptomes", (v) => symptomes = v, maxLines: 2),
                _buildTextField(
                  "Antécédents Récents",
                  (v) => antecedentsRecents = v,
                  maxLines: 2,
                ),
              ]),

              _buildSection("Examen Initial ", [
                _buildRowFields(
                  "Temperature",
                  (v) => temperature = v,
                  "Poids",
                  (v) => poids = v,
                ),
                _buildRowFields(
                  "Tension",
                  (v) => tension = v,
                  "Activité",
                  (v) => activite = v,
                ),
              ]),

              _buildSection("Diagnostic Préliminaire", [
                _buildTextField(
                  "Diagnostic",
                  (v) => diagnostic = v,
                  maxLines: 3,
                ),
              ]),

              _buildSection("Consignes De Prises de Charrge", [
                _buildTextField(
                  "Instructions de Soin",
                  (v) => instructionsSoin = v,
                  maxLines: 3,
                ),
              ]),

              const SizedBox(height: 30),
              // Bouton principal
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: ivSafeGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("✅ Données enregistrées")),
                      );
                    }
                  },
                  child: const Text(
                    "Enregistrer",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Bloc section avec titre
  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffd1d5db), width: 1.2),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            decoration: BoxDecoration(
              gradient: ivSafeGradient,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  /// Deux champs côte à côte
  Widget _buildRowFields(
    String label1,
    Function(String) onSaved1,
    String label2,
    Function(String) onSaved2,
  ) {
    return Row(
      children: [
        Expanded(child: _buildTextField(label1, onSaved1)),
        const SizedBox(width: 12),
        Expanded(child: _buildTextField(label2, onSaved2)),
      ],
    );
  }

  /// Champ texte personnalisé
  Widget _buildTextField(
    String label,
    Function(String) onSaved, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black87),
          filled: true,
          fillColor: const Color(0xfff9fafb),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xff2563eb), width: 2),
          ),
        ),
        maxLines: maxLines,
        validator: (v) => v == null || v.isEmpty ? "⚠ Champ requis" : null,
        onSaved: (v) => onSaved(v!),
      ),
    );
  }
}
