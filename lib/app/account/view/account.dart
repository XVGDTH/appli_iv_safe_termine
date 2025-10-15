// import 'package:appli_iv_save/app/service/api_service.dart';
// import 'package:flutter/material.dart';

// class Account extends StatefulWidget {
//   const Account({super.key});

//   @override
//   State<Account> createState() => _AccountState();
// }

// class _AccountState extends State<Account> {
//   // Exemple de données utilisateur simulées, à remplacer par vos données réelles
//   Map<String, dynamic> userData = {
//     "UID": "N° 03",
//     "Prenom": "Dr Salomon ",
//     "Nom": "Bationo ",
//     "Email": "salomonbationo45@gmail.com",
//     "Téléphone": "64 47 99 72",
//     "Statut": "Infirmier soignant",
//   };

//   final ApiService _apiService = ApiService();

//   @override
//   Widget build(BuildContext context)  {
//     _handleGeUserInfo();
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Mon Compte"),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             const Text(
//               "Informations du compte",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             ...userData.entries
//                 .map(
//                   (entry) => Card(
//                     margin: const EdgeInsets.symmetric(vertical: 8),
//                     child: ListTile(
//                       leading: const Icon(Icons.person),
//                       title: Text(
//                         entry.key,
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       subtitle: Text(entry.value),
//                     ),
//                   ),
//                 )
//                 .toList(),
//             const SizedBox(height: 30),
//             Center(
//               child: ElevatedButton(
//                 onPressed: () {
//                   // Appeler votre logique de déconnexion ici
//                   // Par exemple, vider les tokens, etc.
//                   print("Déconnexion demandée");
//                 },
//                 child: const Text("Se déconnecter"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _handleGeUserInfo() async {
//     print('_handleGeUserInfo');
//     print(await _apiService.getUserInfo());
//     userData = await _apiService.getUserInfo();
//   }
// }

import 'package:appli_iv_save/app/service/api_service.dart';
import 'package:appli_iv_save/app/login/views/login.dart';
import 'package:flutter/material.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  // État de chargement
  bool _isLoading = true;

  // Données utilisateur avec des valeurs par défaut
  Map<String, dynamic> userData = {};

  // Message d'erreur
  String? _errorMessage;

  final ApiService _apiService = ApiService();

  //

  // Liste des champs à exclure de l'affichage
  final Set<String> _excludedFields = {
    'created_at',
    'updated_at',
    'email_verified_at',
    'createdAt',
    'updatedAt',
    'emailVerifiedAt',
    'date_creation',
    'date_modification',
    'date_maj',
    'timestamp',
  };

  @override
  void initState() {
    super.initState();
    // Charger les données au démarrage du widget
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      print('Chargement des informations utilisateur...');
      final userInfo = await _apiService.getUserInfo();

      setState(() {
        userData = userInfo;
        _isLoading = false;
      });

      print('Informations utilisateur chargées: $userInfo');
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Erreur lors du chargement des données: $e';
      });
      print('Erreur lors du chargement: $e');
    }
  }

  Future<void> _handleLogout() async {
    try {
      // Afficher un dialogue de confirmation
      final shouldLogout = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Déconnexion'),
          content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Se déconnecter'),
            ),
          ],
        ),
      );

      if (shouldLogout == true) {
        // Ici tu peux appeler ta méthode de déconnexion de l'API
        // await _apiService.logout();

        // Nettoyer les données locales
        setState(() {
          userData.clear();
        });

        // Rediriger vers la page de connexion (sans utiliser de route nommée)
        if (mounted) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const Login()),
            (route) => false,
          );
        }
      }
    } catch (e) {
      print('Erreur lors de la déconnexion: $e');
      // Afficher un message d'erreur à l'utilisateur
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de la déconnexion: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Compte"),
        backgroundColor: Colors.blueAccent,
        actions: [
          // Bouton de rafraîchissement
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadUserInfo),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Chargement des informations...'),
                  ],
                ),
              )
            : _errorMessage != null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _loadUserInfo,
                      child: const Text('Réessayer'),
                    ),
                  ],
                ),
              )
            : ListView(
                children: [
                  const Text(
                    "Informations du compte",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // Affichage des informations utilisateur (filtré)
                  if (userData.isNotEmpty)
                    ...userData.entries
                        .where(
                          (entry) =>
                              _shouldDisplayField(entry.key, entry.value),
                        )
                        .map(
                          (entry) => Card(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            elevation: 2,
                            child: ListTile(
                              leading: _getIconForField(entry.key),
                              title: Text(
                                _getDisplayName(entry.key),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                _formatFieldValue(entry.key, entry.value),
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        )
                        .toList()
                  else
                    const Card(
                      child: ListTile(
                        leading: Icon(Icons.info_outline),
                        title: Text('Aucune information disponible'),
                      ),
                    ),

                  const SizedBox(height: 30),

                  // Bouton de déconnexion
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _handleLogout,
                      icon: const Icon(Icons.logout),
                      label: const Text("Se déconnecter"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // Méthode pour déterminer si un champ doit être affiché
  bool _shouldDisplayField(String fieldName, dynamic value) {
    // Exclure les champs dans la liste d'exclusion
    if (_excludedFields.contains(fieldName.toLowerCase())) {
      return false;
    }

    // Exclure les valeurs null ou vides
    if (value == null || value.toString().trim().isEmpty) {
      return false;
    }

    // Exclure les champs qui contiennent des mots-clés à éviter
    final fieldLower = fieldName.toLowerCase();
    if (fieldLower.contains('password') ||
        fieldLower.contains('token') ||
        fieldLower.contains('secret') ||
        fieldLower.contains('key')) {
      return false;
    }

    return true;
  }

  // Méthode pour obtenir un nom d'affichage plus joli
  String _getDisplayName(String fieldName) {
    switch (fieldName.toLowerCase()) {
      case 'uid':
        return 'Identifiant';
      case 'id':
        return 'ID Utilisateur';
      case 'name':
        return 'Nom complet';
      case 'prenom':
        return 'Prénom';
      case 'nom':
        return 'Nom de famille';
      case 'email':
        return 'Adresse email';
      case 'telephone':
      case 'phone':
        return 'Téléphone';
      case 'statut':
      case 'status':
        return 'Statut professionnel';
      case 'role':
        return 'Rôle';
      case 'profession':
        return 'Profession';
      default:
        // Capitaliser la première lettre et remplacer les underscores
        return fieldName
            .split('_')
            .map(
              (word) =>
                  word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1),
            )
            .join(' ');
    }
  }

  // Méthode pour formater la valeur d'un champ
  String _formatFieldValue(String fieldName, dynamic value) {
    if (value == null) return 'Non renseigné';

    final stringValue = value.toString().trim();
    if (stringValue.isEmpty) return 'Non renseigné';

    // Formatage spécial pour certains champs
    switch (fieldName.toLowerCase()) {
      case 'email':
        return stringValue.toLowerCase();
      case 'telephone':
      case 'phone':
        // Formater le numéro de téléphone si nécessaire
        return _formatPhoneNumber(stringValue);
      default:
        return stringValue;
    }
  }

  // Méthode pour formater un numéro de téléphone
  String _formatPhoneNumber(String phone) {
    // Enlever tous les caractères non numériques
    final cleanPhone = phone.replaceAll(RegExp(r'[^0-9]'), '');

    // Si c'est un numéro à 8 chiffres (format burkinabé)
    if (cleanPhone.length == 8) {
      return '${cleanPhone.substring(0, 2)} ${cleanPhone.substring(2, 4)} ${cleanPhone.substring(4, 6)} ${cleanPhone.substring(6, 8)}';
    }

    // Si c'est un numéro à 10 chiffres
    if (cleanPhone.length == 10) {
      return '${cleanPhone.substring(0, 2)} ${cleanPhone.substring(2, 4)} ${cleanPhone.substring(4, 6)} ${cleanPhone.substring(6, 8)} ${cleanPhone.substring(8, 10)}';
    }

    // Sinon, retourner le numéro original
    return phone;
  }

  // Méthode pour obtenir l'icône appropriée selon le champ
  Icon _getIconForField(String fieldName) {
    switch (fieldName.toLowerCase()) {
      case 'uid':
      case 'id':
        return const Icon(Icons.badge, color: Colors.blue);
      case 'name':
      case 'prenom':
      case 'prénom':
      case 'nom':
        return const Icon(Icons.person, color: Colors.green);
      case 'email':
        return const Icon(Icons.email, color: Colors.orange);
      case 'téléphone':
      case 'telephone':
      case 'phone':
        return const Icon(Icons.phone, color: Colors.purple);
      case 'statut':
      case 'status':
      case 'role':
        return const Icon(Icons.work, color: Colors.teal);
      case 'profession':
        return const Icon(Icons.medical_services, color: Colors.red);
      default:
        return const Icon(Icons.info, color: Colors.grey);
    }
  }
}
