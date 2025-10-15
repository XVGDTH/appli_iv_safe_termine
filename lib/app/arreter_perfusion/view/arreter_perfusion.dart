// import 'package:appli_iv_save/app/info_perfusion/view/info_perfusion.dart';
// import 'package:flutter/material.dart';

// class ArreterPerfusion extends StatefulWidget {
//   const ArreterPerfusion({super.key});

//   @override
//   State<ArreterPerfusion> createState() => _ArreterPerfusionState();
// }

// class _ArreterPerfusionState extends State<ArreterPerfusion> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(actions: []),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 120.0,
//               height: 120.0,
//               decoration: BoxDecoration(
//                 color: Colors.green[100],
//                 shape: BoxShape.circle,
//                 border: Border.all(color: Colors.green[300]!, width: 2.0),
//               ),
//               child: const Icon(Icons.check, color: Colors.green, size: 60.0),
//             ),
//             const SizedBox(height: 20.0),
//             const Text(
//               'Perfusion arrêtée',
//               style: TextStyle(
//                 fontSize: 24.0,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const InfoPerfusion()),
//           );
//         },
//         backgroundColor: Colors.green,
//         child: const Text(
//           'Infos Perfusion',
//           style: TextStyle(color: Colors.white, fontSize: 12.0),
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//     );
//   }
// }

import 'package:appli_iv_save/app/info_perfusion/view/info_perfusion.dart';
import 'package:flutter/material.dart';

class ArreterPerfusion extends StatefulWidget {
  const ArreterPerfusion({super.key});

  @override
  State<ArreterPerfusion> createState() => _ArreterPerfusionState();
}

class _ArreterPerfusionState extends State<ArreterPerfusion>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: []),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône agrandie avec animation
            Container(
              width: 160.0,
              height: 160.0,
              decoration: BoxDecoration(
                color: Colors.green[100],
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green[300]!, width: 3.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(Icons.check, color: Colors.green, size: 80.0),
            ),
            const SizedBox(height: 25.0),
            const Text(
              'Perfusion arrêtée',
              style: TextStyle(
                fontSize: 26.0,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 40.0),
            // Texte cliquable avec animation et effet de survol
            MouseRegion(
              onEnter: (_) {
                setState(() {
                  _isHovered = true;
                });
                _animationController.forward();
              },
              onExit: (_) {
                setState(() {
                  _isHovered = false;
                });
                _animationController.reverse();
              },
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InfoPerfusion(),
                    ),
                  );
                },
                child: AnimatedBuilder(
                  animation: _scaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32.0,
                          vertical: 16.0,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _isHovered
                                ? [Colors.green[400]!, Colors.green[600]!]
                                : [Colors.green[300]!, Colors.green[500]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25.0),
                          boxShadow: [
                            BoxShadow(
                              color: _isHovered
                                  ? Colors.green.withOpacity(0.4)
                                  : Colors.green.withOpacity(0.2),
                              blurRadius: _isHovered ? 12 : 8,
                              offset: Offset(0, _isHovered ? 6 : 4),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.green[200]!,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.white,
                              size: _isHovered ? 22 : 20,
                            ),
                            const SizedBox(width: 12.0),
                            Text(
                              'Voir infos patient',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: _isHovered ? 18.0 : 16.0,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
