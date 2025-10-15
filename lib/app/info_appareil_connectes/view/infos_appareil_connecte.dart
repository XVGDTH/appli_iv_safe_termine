// import 'package:appli_iv_save/app/arreter_perfusion/view/arreter_perfusion.dart';
// import 'package:flutter/material.dart';

// class InfosAppareilConnecte extends StatefulWidget {
//   const InfosAppareilConnecte({super.key});

//   @override
//   State<InfosAppareilConnecte> createState() => _InfosAppareilConnecteState();
// }

// class _InfosAppareilConnecteState extends State<InfosAppareilConnecte> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text('Infos Appareil Connecté'),
//         ),
//         elevation: 2,
//       ),
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             final isTablet = constraints.maxWidth > 600;
//             final horizontalPadding = isTablet ? 24.0 : 16.0;
//             final verticalSpacing = isTablet ? 20.0 : 16.0;

//             return SingleChildScrollView(
//               padding: EdgeInsets.symmetric(
//                 horizontal: horizontalPadding,
//                 vertical: 16.0,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // Alert d'anomalie
//                   _buildAnomalieAlert(constraints),
//                   SizedBox(height: verticalSpacing),

//                   // Temps restant
//                   _buildTempsRestant(constraints),
//                   SizedBox(height: verticalSpacing),

//                   // Layout responsive pour les cartes
//                   if (isTablet)
//                     _buildTabletLayout(constraints)
//                   else
//                     _buildMobileLayout(constraints),

//                   SizedBox(height: verticalSpacing * 1.5),

//                   // Bouton d'arrêt de perfusion
//                   _buildArreterPerfusionButton(constraints),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildAnomalieAlert(BoxConstraints constraints) {
//     final isSmallScreen = constraints.maxWidth < 360;

//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: isSmallScreen ? 12.0 : 16.0,
//         vertical: 12.0,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.red[50],
//         border: Border.all(color: Colors.red[300]!),
//         borderRadius: BorderRadius.circular(12.0),
//       ),
//       child: isSmallScreen
//           ? Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.warning_amber_rounded,
//                       color: Colors.red[600],
//                       size: 20,
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         'Anomalie détectée',
//                         style: TextStyle(
//                           color: Colors.red[700],
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: _buildDetailsButton(),
//                 ),
//               ],
//             )
//           : Row(
//               children: [
//                 Icon(
//                   Icons.warning_amber_rounded,
//                   color: Colors.red[600],
//                   size: 24,
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Text(
//                     'Anomalie détectée',
//                     style: TextStyle(
//                       color: Colors.red[700],
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//                 _buildDetailsButton(),
//               ],
//             ),
//     );
//   }

//   Widget _buildDetailsButton() {
//     return TextButton(
//       onPressed: () {
//         _showAnomalieDetails();
//       },
//       style: TextButton.styleFrom(
//         foregroundColor: Colors.red[700],
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//         minimumSize: const Size(60, 32),
//       ),
//       child: const FittedBox(
//         fit: BoxFit.scaleDown,
//         child: Text('Détails', style: TextStyle(fontWeight: FontWeight.w600)),
//       ),
//     );
//   }

//   Widget _buildTempsRestant(BoxConstraints constraints) {
//     final isSmallScreen = constraints.maxWidth < 360;
//     final fontSize = isSmallScreen ? 14.0 : 16.0;
//     final boldFontSize = isSmallScreen ? 16.0 : 18.0;

//     return Container(
//       padding: const EdgeInsets.all(16.0),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.red[100]!, Colors.red[50]!],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(12.0),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.red.withOpacity(0.1),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(
//             Icons.access_time,
//             color: Colors.red[600],
//             size: isSmallScreen ? 20 : 24,
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: FittedBox(
//               fit: BoxFit.scaleDown,
//               alignment: Alignment.centerLeft,
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     'Temps restant: ',
//                     style: TextStyle(
//                       color: Colors.red[800],
//                       fontSize: fontSize,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   Text(
//                     '3h45min',
//                     style: TextStyle(
//                       color: Colors.red[700],
//                       fontSize: boldFontSize,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabletLayout(BoxConstraints constraints) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(child: _buildAppareilCard(constraints)),
//         const SizedBox(width: 20),
//         Expanded(child: _buildPatientCard(constraints)),
//       ],
//     );
//   }

//   Widget _buildMobileLayout(BoxConstraints constraints) {
//     return Column(
//       children: [
//         _buildAppareilCard(constraints),
//         const SizedBox(height: 16.0),
//         _buildPatientCard(constraints),
//       ],
//     );
//   }

//   Widget _buildAppareilCard(BoxConstraints constraints) {
//     final isSmallScreen = constraints.maxWidth < 360;
//     final titleFontSize = isSmallScreen ? 14.0 : 16.0;

//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: EdgeInsets.all(isSmallScreen ? 16.0 : 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   Icons.medical_services,
//                   color: Colors.purple[600],
//                   size: isSmallScreen ? 20 : 24,
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: FittedBox(
//                     fit: BoxFit.scaleDown,
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Informations de l\'appareil',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: titleFontSize,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16.0),

//             _buildInfoChip(
//               'Identifiant',
//               'IV-SAFE 178934',
//               Colors.blue,
//               constraints,
//             ),
//             const SizedBox(height: 12.0),

//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.purple[50],
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.purple[200]!),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   FittedBox(
//                     fit: BoxFit.scaleDown,
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Artesunate IV',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: titleFontSize,
//                         color: Colors.purple[700],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 12.0),
//                   _buildInfoRow('Volume initial', '200ml', constraints),
//                   _buildInfoRow('Volume restant', '150ml', constraints),
//                   _buildInfoRow('Durée', '5h', constraints),
//                   _buildInfoRow('Débit courant', '5ml/10min', constraints),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 16.0),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.purple[600],
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   elevation: 2,
//                 ),
//                 onPressed: () {
//                   _showModifierAppareilDialog();
//                 },
//                 icon: Icon(Icons.edit, size: isSmallScreen ? 18 : 20),
//                 label: FittedBox(
//                   fit: BoxFit.scaleDown,
//                   child: Text(
//                     'Modifier',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: isSmallScreen ? 14 : 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPatientCard(BoxConstraints constraints) {
//     final isSmallScreen = constraints.maxWidth < 360;
//     final titleFontSize = isSmallScreen ? 14.0 : 16.0;

//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: EdgeInsets.all(isSmallScreen ? 16.0 : 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   Icons.person,
//                   color: Colors.green[600],
//                   size: isSmallScreen ? 20 : 24,
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: FittedBox(
//                     fit: BoxFit.scaleDown,
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Informations du Patient',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: titleFontSize,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16.0),

//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.green[50],
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.green[200]!),
//               ),
//               child: Column(
//                 children: [
//                   _buildInfoRow(
//                     'Nom et prénom',
//                     'Non renseigné',
//                     constraints,
//                     isEmptyValue: true,
//                   ),
//                   _buildVitalRow(
//                     'Température',
//                     '36°C',
//                     Icons.thermostat,
//                     Colors.orange,
//                     constraints,
//                   ),
//                   _buildVitalRow(
//                     'Tension',
//                     '120/80 mmHg',
//                     Icons.favorite,
//                     Colors.red,
//                     constraints,
//                   ),
//                   _buildVitalRow(
//                     'Rythme cardiaque',
//                     '60 bpm',
//                     Icons.monitor_heart,
//                     Colors.pink,
//                     constraints,
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 16.0),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green[600],
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   elevation: 2,
//                 ),
//                 onPressed: () {
//                   _showModifierPatientDialog();
//                 },
//                 icon: Icon(Icons.edit, size: isSmallScreen ? 18 : 20),
//                 label: FittedBox(
//                   fit: BoxFit.scaleDown,
//                   child: Text(
//                     'Modifier',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: isSmallScreen ? 14 : 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoChip(
//     String label,
//     String value,
//     Color color,
//     BoxConstraints constraints,
//   ) {
//     final isSmallScreen = constraints.maxWidth < 360;

//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: isSmallScreen ? 8 : 12,
//         vertical: 8,
//       ),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: color.withOpacity(0.3)),
//       ),
//       child: FittedBox(
//         fit: BoxFit.scaleDown,
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               '$label: ',
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//                 color: color.withOpacity(0.8),
//                 fontSize: isSmallScreen ? 12 : 14,
//               ),
//             ),
//             Text(
//               value,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: color,
//                 fontSize: isSmallScreen ? 12 : 14,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(
//     String label,
//     String value,
//     BoxConstraints constraints, {
//     bool isEmptyValue = false,
//   }) {
//     final isSmallScreen = constraints.maxWidth < 360;
//     final fontSize = isSmallScreen ? 12.0 : 14.0;

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 3,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//                 fontSize: fontSize,
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             flex: 2,
//             child: Text(
//               isEmptyValue && value.isEmpty ? 'Non renseigné' : value,
//               textAlign: TextAlign.end,
//               style: TextStyle(
//                 fontWeight: FontWeight.w600,
//                 color: isEmptyValue && value.isEmpty
//                     ? Colors.grey[600]
//                     : Colors.black,
//                 fontSize: fontSize,
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVitalRow(
//     String label,
//     String value,
//     IconData icon,
//     Color color,
//     BoxConstraints constraints,
//   ) {
//     final isSmallScreen = constraints.maxWidth < 360;
//     final fontSize = isSmallScreen ? 12.0 : 14.0;
//     final iconSize = isSmallScreen ? 14.0 : 16.0;

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         children: [
//           Icon(icon, size: iconSize, color: color),
//           const SizedBox(width: 8),
//           Expanded(
//             flex: 3,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//                 fontSize: fontSize,
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           const SizedBox(width: 8),
//           Flexible(
//             flex: 2,
//             child: FittedBox(
//               fit: BoxFit.scaleDown,
//               alignment: Alignment.centerRight,
//               child: Text(
//                 value,
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: color,
//                   fontSize: fontSize,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildArreterPerfusionButton(BoxConstraints constraints) {
//     final isSmallScreen = constraints.maxWidth < 360;

//     return Container(
//       width: double.infinity,
//       height: isSmallScreen ? 48 : 56,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.purple.withOpacity(0.3),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ElevatedButton.icon(
//         onPressed: () {
//           _showArreterPerfusionConfirmation();
//         },
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.purple[700],
//           foregroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           elevation: 0,
//         ),
//         icon: Icon(Icons.stop, size: isSmallScreen ? 20 : 24),
//         label: FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text(
//             'Arrêter la perfusion',
//             style: TextStyle(
//               fontSize: isSmallScreen ? 14 : 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // Méthodes pour les dialogues et actions
//   void _showAnomalieDetails() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text('Détails de l\'anomalie'),
//         ),
//         content: const SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('• Débit irrégulier détecté'),
//               Text('• Pression anormale dans le système'),
//               Text('• Vérification recommandée'),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showModifierAppareilDialog() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text('Modification de l\'appareil'),
//         ),
//       ),
//     );
//   }

//   void _showModifierPatientDialog() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text('Modification des informations patient'),
//         ),
//       ),
//     );
//   }

//   void _showArreterPerfusionConfirmation() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text('Arrêter la perfusion'),
//         ),
//         content: const SingleChildScrollView(
//           child: Text(
//             'Êtes-vous sûr de vouloir arrêter la perfusion ?\n'
//             'Cette action nécessitera une confirmation supplémentaire.',
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const FittedBox(
//               fit: BoxFit.scaleDown,
//               child: Text('Annuler'),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const ArreterPerfusion(),
//                 ),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red,
//               foregroundColor: Colors.white,
//             ),
//             child: const FittedBox(
//               fit: BoxFit.scaleDown,
//               child: Text('Confirmer'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:appli_iv_save/app/arreter_perfusion/view/arreter_perfusion.dart';
import 'package:flutter/material.dart';

class InfosAppareilConnecte extends StatefulWidget {
  const InfosAppareilConnecte({super.key});

  @override
  State<InfosAppareilConnecte> createState() => _InfosAppareilConnecteState();
}

class _InfosAppareilConnecteState extends State<InfosAppareilConnecte> {
  // Variable pour gérer l'état du bouton pause/redémarrer
  bool isPaused = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Infos Appareil Connecté'),
        ),
        elevation: 2,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth > 600;
            final horizontalPadding = isTablet ? 24.0 : 16.0;
            final verticalSpacing = isTablet ? 20.0 : 16.0;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Alert d'anomalie
                  _buildAnomalieAlert(constraints),
                  SizedBox(height: verticalSpacing),
                  // Temps restant
                  _buildTempsRestant(constraints),
                  SizedBox(height: verticalSpacing),
                  // Layout responsive pour les cartes
                  if (isTablet)
                    _buildTabletLayout(constraints)
                  else
                    _buildMobileLayout(constraints),
                  SizedBox(height: verticalSpacing * 1.5),
                  // Boutons d'arrêt et pause de perfusion
                  _buildButtonsRow(constraints),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAnomalieAlert(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 360;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 12.0 : 16.0,
        vertical: 12.0,
      ),
      decoration: BoxDecoration(
        color: Colors.red[50],
        border: Border.all(color: Colors.red[300]!),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: isSmallScreen
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: Colors.red[600],
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Anomalie détectée',
                        style: TextStyle(
                          color: Colors.red[700],
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: _buildDetailsButton(),
                ),
              ],
            )
          : Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.red[600],
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Anomalie détectée',
                    style: TextStyle(
                      color: Colors.red[700],
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
                _buildDetailsButton(),
              ],
            ),
    );
  }

  Widget _buildDetailsButton() {
    return TextButton(
      onPressed: () {
        _showAnomalieDetails();
      },
      style: TextButton.styleFrom(
        foregroundColor: Colors.red[700],
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        minimumSize: const Size(60, 32),
      ),
      child: const FittedBox(
        fit: BoxFit.scaleDown,
        child: Text('Détails', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildTempsRestant(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 360;
    final fontSize = isSmallScreen ? 14.0 : 16.0;
    final boldFontSize = isSmallScreen ? 16.0 : 18.0;
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red[100]!, Colors.red[50]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.access_time,
            color: Colors.red[600],
            size: isSmallScreen ? 20 : 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Temps restant: ',
                    style: TextStyle(
                      color: Colors.red[800],
                      fontSize: fontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '3h45min',
                    style: TextStyle(
                      color: Colors.red[700],
                      fontSize: boldFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout(BoxConstraints constraints) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildAppareilCard(constraints)),
        const SizedBox(width: 20),
        Expanded(child: _buildPatientCard(constraints)),
      ],
    );
  }

  Widget _buildMobileLayout(BoxConstraints constraints) {
    return Column(
      children: [
        _buildAppareilCard(constraints),
        const SizedBox(height: 16.0),
        _buildPatientCard(constraints),
      ],
    );
  }

  Widget _buildAppareilCard(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 360;
    final titleFontSize = isSmallScreen ? 14.0 : 16.0;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(isSmallScreen ? 16.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.medical_services,
                  color: Colors.purple[600],
                  size: isSmallScreen ? 20 : 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Informations de l\'appareil',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: titleFontSize,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            _buildInfoChip(
              'Identifiant',
              'IV-SAFE 178934',
              Colors.blue,
              constraints,
            ),
            const SizedBox(height: 12.0),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.purple[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Artesunate IV',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: titleFontSize,
                        color: Colors.purple[700],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  _buildInfoRow('Volume initial', '200ml', constraints),
                  _buildInfoRow('Volume restant', '150ml', constraints),
                  _buildInfoRow('Durée', '5h', constraints),
                  _buildInfoRow('Débit courant', '5ml/10min', constraints),
                ],
              ),
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                onPressed: () {
                  _showModifierAppareilDialog();
                },
                icon: Icon(Icons.edit, size: isSmallScreen ? 18 : 20),
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Modifier',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isSmallScreen ? 14 : 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientCard(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 360;
    final titleFontSize = isSmallScreen ? 14.0 : 16.0;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(isSmallScreen ? 16.0 : 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.person,
                  color: Colors.green[600],
                  size: isSmallScreen ? 20 : 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Informations du Patient',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: titleFontSize,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[200]!),
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                    'Nom et prénom',
                    'Non renseigné',
                    constraints,
                    isEmptyValue: true,
                  ),
                  _buildVitalRow(
                    'Température',
                    '36°C',
                    Icons.thermostat,
                    Colors.orange,
                    constraints,
                  ),
                  _buildVitalRow(
                    'Tension',
                    '120/80 mmHg',
                    Icons.favorite,
                    Colors.red,
                    constraints,
                  ),
                  _buildVitalRow(
                    'Rythme cardiaque',
                    '60 bpm',
                    Icons.monitor_heart,
                    Colors.pink,
                    constraints,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                onPressed: () {
                  _showModifierPatientDialog();
                },
                icon: Icon(Icons.edit, size: isSmallScreen ? 18 : 20),
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Modifier',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isSmallScreen ? 14 : 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(
    String label,
    String value,
    Color color,
    BoxConstraints constraints,
  ) {
    final isSmallScreen = constraints.maxWidth < 360;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 8 : 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$label: ',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: color.withOpacity(0.8),
                fontSize: isSmallScreen ? 12 : 14,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
                fontSize: isSmallScreen ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    String label,
    String value,
    BoxConstraints constraints, {
    bool isEmptyValue = false,
  }) {
    final isSmallScreen = constraints.maxWidth < 360;
    final fontSize = isSmallScreen ? 12.0 : 14.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.black87,
                fontSize: fontSize,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(
              isEmptyValue && value.isEmpty ? 'Non renseigné' : value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isEmptyValue && value.isEmpty
                    ? Colors.grey[600]
                    : Colors.black,
                fontSize: fontSize,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalRow(
    String label,
    String value,
    IconData icon,
    Color color,
    BoxConstraints constraints,
  ) {
    final isSmallScreen = constraints.maxWidth < 360;
    final fontSize = isSmallScreen ? 12.0 : 14.0;
    final iconSize = isSmallScreen ? 14.0 : 16.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: iconSize, color: color),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.black87,
                fontSize: fontSize,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 2,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: color,
                  fontSize: fontSize,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Nouveau widget pour les deux boutons côte à côte
  Widget _buildButtonsRow(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 360;

    return Row(
      children: [
        // Bouton Pause/Redémarrer
        Expanded(
          child: Container(
            height: isSmallScreen ? 48 : 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: (isPaused ? Colors.green : Colors.orange).withOpacity(
                    0.3,
                  ),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () {
                _togglePause();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isPaused
                    ? Colors.green[700]
                    : Colors.orange[700],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              icon: Icon(
                isPaused ? Icons.play_arrow : Icons.pause,
                size: isSmallScreen ? 20 : 24,
              ),
              label: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  isPaused ? 'Redémarrer perfusion' : 'Pause',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),

        // Espacement entre les boutons
        const SizedBox(width: 16),

        // Bouton Arrêter perfusion
        Expanded(
          child: Container(
            height: isSmallScreen ? 48 : 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () {
                _showArreterPerfusionConfirmation();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple[700],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              icon: Icon(Icons.stop, size: isSmallScreen ? 20 : 24),
              label: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Arrêter la perfusion',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Méthodes pour les dialogues et actions
  void _showAnomalieDetails() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Détails de l\'anomalie'),
        ),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('• Débit irrégulier détecté'),
              Text('• Pression anormale dans le système'),
              Text('• Vérification recommandée'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showModifierAppareilDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Modification de l\'appareil'),
        ),
      ),
    );
  }

  void _showModifierPatientDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Modification des informations patient'),
        ),
      ),
    );
  }

  void _showArreterPerfusionConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Arrêter la perfusion'),
        ),
        content: const SingleChildScrollView(
          child: Text(
            'Êtes-vous sûr de vouloir arrêter la perfusion ?\n'
            'Cette action nécessitera une confirmation supplémentaire.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('Annuler'),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ArreterPerfusion(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('Confirmer'),
            ),
          ),
        ],
      ),
    );
  }

  // Nouvelle méthode pour gérer le changement d'état du bouton pause
  void _togglePause() {
    setState(() {
      isPaused = !isPaused;
    });

    // Afficher un message pour confirmer l'action
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            isPaused ? 'Perfusion mise en pause' : 'Perfusion redémarrée',
          ),
        ),
        backgroundColor: isPaused ? Colors.orange : Colors.green,
      ),
    );
  }
}
