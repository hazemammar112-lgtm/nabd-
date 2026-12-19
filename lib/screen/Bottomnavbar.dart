// import 'package:flutter/material.dart';
// import 'package:nabd_plus/screen/donorProfile.dart';

// class Bottomnavbar extends StatefulWidget {
//   const Bottomnavbar({super.key});

//   @override
//   State<Bottomnavbar> createState() => _BottomnavbarState();
// }

// class _BottomnavbarState extends State<Bottomnavbar> {
//   int currentIndex = 3;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: DonorProfile(),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         onTap: (value) {
//           setState(() {
//             currentIndex = value;
//           });
//         },
//         type: BottomNavigationBarType.fixed,
//         unselectedItemColor: Color(0xff4A5568),
//         selectedItemColor: Color(0xffA30D26),
//         selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: .w700),

//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.gpp_good_outlined),
//             label: "Passport",
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: "My QR"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.warning_amber_outlined),
//             label: "SOS",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.water_drop_outlined),
//             label: "Donate",
//           ),
//         ],
//       ),
//     );
//   }
// }
