// import 'package:appli_iv_save/app/welcome/view/welcome.dart';
// import 'package:flutter/material.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   final TextEditingController identifiantController = TextEditingController();
//   final TextEditingController mdpController = TextEditingController();

//   @override
//   void dispose() {
//     identifiantController.dispose();
//     mdpController.dispose();
//     super.dispose();
//   }

//   void _handleLogin() {
//     String identifiant = identifiantController.text;
//     String motDePasse = mdpController.text;

//     // Exemple de logique simple
//     if (identifiant.isNotEmpty && motDePasse.isNotEmpty) {
//       print("Identifiant: $identifiant");
//       print("Mot de passe: $motDePasse");
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Connexion réussie')));
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Veuillez remplir tous les champs')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         // Centré pour les grands écrans
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               ClipPath(
//                 clipper: HeaderClipper(),
//                 child: SizedBox(
//                   width: 600, // Largeur fixe pour desktop
//                   height: 220,
//                   child: Image.asset(
//                     'assets/images/logo3.png',
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Image.asset(
//                       'assets/images/logo2.jpg',
//                       width: 85,
//                       height: 90,
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 14),
//               const Text(
//                 "Connexion",
//                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 22),
//               Container(
//                 width: 400,
//                 margin: const EdgeInsets.symmetric(horizontal: 28),
//                 child: TextFormField(
//                   controller: identifiantController,
//                   decoration: InputDecoration(
//                     labelText: "Identifiant",
//                     prefixIcon: Icon(Icons.person),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Container(
//                 width: 400,
//                 margin: const EdgeInsets.symmetric(horizontal: 28),
//                 child: TextFormField(
//                   controller: mdpController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     labelText: "Mot de passe",
//                     prefixIcon: Icon(Icons.lock),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 26),
//               Container(
//                 width: 400,
//                 margin: const EdgeInsets.symmetric(horizontal: 28),
//                 child: ElevatedButton(
//                   onPressed: _handleLogin,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xFFE6187A),
//                     // backgroundColor: Colors.blue[700],
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: InkWell(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => Welcome()),
//                       );
//                     },
//                     child: const Text(
//                       'Se connecter',
//                       style: TextStyle(
//                         fontSize: 24,
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class HeaderClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(0, size.height - 40);
//     path.quadraticBezierTo(
//       size.width / 2,
//       size.height,
//       size.width,
//       size.height - 40,
//     );
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

// import 'package:appli_iv_save/app/login/controller/auth_controller.dart';
// import 'package:appli_iv_save/app/welcome/view/welcome.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class Login extends StatefulWidget {
//   const Login({Key? key}) : super(key: key);

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   final _formKey = GlobalKey<FormState>();
//   final _idController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;

//   @override
//   void dispose() {
//     _idController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   Future<void> _handleLogin() async {
//     if (_formKey.currentState!.validate()) {
//       final authController = Provider.of<AuthController>(
//         context,
//         listen: false,
//       );

//       authController.clearError();

//       final id = int.tryParse(_idController.text);
//       if (id == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('L\'ID doit être un nombre entier'),
//             backgroundColor: Colors.red,
//           ),
//         );
//         return;
//       }

//       final success = await authController.login(id, _passwordController.text);

//       if (success) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => Welcome()),
//         );
//         // Si la connexion réussit, vous pouvez naviguer vers une autre page si nécessaire.
//         // Cependant, l'utilisateur a demandé à rester sur la page de login/home.
//         // Si vous voulez une redirection, décommentez et adaptez :
//         // Navigator.of(context).pushReplacementNamed('/home');
//       } else {
//         if (authController.errorMessage != null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(authController.errorMessage!),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Connexion'), centerTitle: true),
//       body: Consumer<AuthController>(
//         builder: (context, authController, child) {
//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text(
//                     'Connexion',
//                     style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 40),

//                   TextFormField(
//                     controller: _idController,
//                     keyboardType: TextInputType.number,
//                     decoration: const InputDecoration(
//                       labelText: 'ID Utilisateur',
//                       hintText: 'Entrez votre ID',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.person),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Veuillez entrer votre ID';
//                       }
//                       if (int.tryParse(value) == null) {
//                         return 'L\'ID doit être un nombre';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 20),

//                   TextFormField(
//                     controller: _passwordController,
//                     obscureText: _obscurePassword,
//                     decoration: InputDecoration(
//                       labelText: 'Mot de passe',
//                       hintText: 'Entrez votre mot de passe',
//                       border: const OutlineInputBorder(),
//                       prefixIcon: const Icon(Icons.lock),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _obscurePassword
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _obscurePassword = !_obscurePassword;
//                           });
//                         },
//                       ),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Veuillez entrer votre mot de passe';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 30),

//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: authController.isLoading ? null : _handleLogin,
//                       style: ElevatedButton.styleFrom(
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: authController.isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text(
//                               'Se connecter',
//                               style: TextStyle(fontSize: 16),
//                             ),
//                     ),
//                   ),

//                   if (authController.errorMessage != null) ...[
//                     const SizedBox(height: 20),
//                     Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: Colors.red.shade100,
//                         borderRadius: BorderRadius.circular(8),
//                         border: Border.all(color: Colors.red.shade300),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(Icons.error, color: Colors.red.shade700),
//                           const SizedBox(width: 8),
//                           Expanded(
//                             child: Text(
//                               authController.errorMessage!,
//                               style: TextStyle(color: Colors.red.shade700),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],

//                   const SizedBox(height: 20),

//                   TextButton(
//                     onPressed: () {
//                       _idController.text = '1'; // Remplacez par un ID valide
//                       _passwordController.text =
//                           'password123'; // Remplacez par le bon mot de passe
//                     },
//                     child: const Text('Remplir avec des données de test'),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:appli_iv_save/app/login/controller/auth_controller.dart';
import 'package:appli_iv_save/app/welcome/view/welcome.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController identifiantController = TextEditingController();
  final TextEditingController mdpController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    identifiantController.dispose();
    mdpController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final authController = Provider.of<AuthController>(context, listen: false);
    authController.clearError();

    final id = int.tryParse(identifiantController.text);
    if (id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('L\'ID doit être un nombre entier'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (mdpController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez entrer votre mot de passe'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final success = await authController.login(id, mdpController.text);

    if (success) {
      // Connexion réussie : navigate to welcome page
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Welcome()),
        );
      }
    } else {
      if (authController.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authController.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipPath(
                clipper: HeaderClipper(),
                child: SizedBox(
                  width: 600,
                  height: 220,
                  child: Image.asset(
                    'assets/images/acceuil.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/logo2.jpg',
                      width: 85,
                      height: 90,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Connexion",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 22),
              Container(
                width: 400,
                margin: const EdgeInsets.symmetric(horizontal: 28),
                child: TextFormField(
                  controller: identifiantController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Identifiant",
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 400,
                margin: const EdgeInsets.symmetric(horizontal: 28),
                child: TextFormField(
                  controller: mdpController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: "Mot de passe",
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Consumer<AuthController>(
                builder: (context, authController, child) {
                  return Container(
                    width: 400,
                    margin: const EdgeInsets.symmetric(horizontal: 28),
                    child: ElevatedButton(
                      onPressed: authController.isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE6187A),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: authController.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'Se connecter',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
