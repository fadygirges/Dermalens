// import 'package:dermalens/pages/profile.dart';
// import 'package:dermalens/pages/results.dart';
// import 'package:dermalens/pages/settings.dart';
// import 'package:flutter/material.dart';
// import 'package:dermalens/pages/home.dart';
// import 'package:dermalens/pages/login.dart';
// import 'package:dermalens/pages/signup.dart';
// import 'package:dermalens/utils.dart';

// class DermalensApp extends StatefulWidget {
//   const DermalensApp({super.key});



//   @override
//   _DermalensAppState createState() => _DermalensAppState();
// }

// class _DermalensAppState extends State<DermalensApp> {
//   int selectedindex = 0;
//   List<Widget> listwidget = [
//     const Home(),
//     const Profile(),
//     const Results(),
//     const Settings(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       selectedindex = index;
//     });
//   }


//    @override
//   void initState() {
//     super.initState();
//     // تحديد الصفحة المحددة بشكل افتراضي عند تسجيل الدخول
//     selectedindex = 0;
//   }

//   @override
//   Widget build(BuildContext context) {
//     double baseWidth = 393;
//     double fem = MediaQuery.of(context).size.width / baseWidth;
//     double ffem = fem * 0.97;
//     return MaterialApp(
//       home: Scaffold(
//         bottomNavigationBar: BottomNavigationBar(
//           onTap: _onItemTapped,
//           currentIndex: selectedindex,
//           selectedItemColor: const Color(0xff12aaff),
//           unselectedItemColor: const Color(0xff898989),
//           selectedFontSize: 10*ffem,
//           unselectedFontSize: 10*ffem,
//           items: <BottomNavigationBarItem>[
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 'assets/page-1/images/vector-WSA.png',
//                 width: 28*fem,
//                 height: 28*fem,
//               ),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 'assets/page-1/images/vector-PbC.png',
//                 width: 35*fem,
//                 height: 25*fem,
//               ),
//               label: 'Results',
//             ),
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 'assets/page-1/images/group-3-pwG.png',
//                 width: 27*fem,
//                 height: 27*fem,
//               ),
//               label: 'Profile',
//             ),
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 'assets/page-1/images/vector-Hjk.png',
//                 width: 25*fem,
//                 height: 26*fem,
//               ),
//               label: 'Settings',
//             ),
//           ],
//         ),
//       body: Container(child: listwidget.elementAt(selectedindex)),

//       ),
//       title: 'dermalens',
//       initialRoute: "login",
//       debugShowCheckedModeBanner: false,
//       scrollBehavior: MyCustomScrollBehavior(),
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       routes: {
//         "home": (context) => const Home(),
//         "login": (context) => const Login(),
//         "signup": (context) => const Signup(),
//       },
//     );
//   }
// }
