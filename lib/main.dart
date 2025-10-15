// import 'package:appli_iv_save/app/login/views/login.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'IV-SAFE', // Ajout d'un titre pour l'application
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const Login(),
//     );
//   }
// }


import 'package:appli_iv_save/app/login/controller/auth_controller.dart';
import 'package:appli_iv_save/app/login/views/login.dart';
import 'package:appli_iv_save/app/welcome/view/welcome.dart';
import 'package:appli_iv_save/app/account/view/account.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'IV-SAFE',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const Login(), // Always show the Login page
        routes: {
          '/login': (_) => const Login(),
          '/welcome': (_) => const Welcome(),
          '/account': (_) => const Account(),
        },
      ),
    );
  }
}
