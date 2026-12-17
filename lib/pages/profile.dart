import 'package:dermalens/pages/home.dart';
import 'package:dermalens/pages/results.dart';
import 'package:dermalens/pages/settings.dart';
import 'package:flutter/material.dart';
import 'package:dermalens/utils.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Scaffold(
       body:  
          SizedBox(
          width: double.infinity,
          child: Container(
            // profileULv (67:2)
            padding: EdgeInsets.fromLTRB(0*fem, 20*fem, 0*fem, 15*fem),
            width: double.infinity,
            decoration: const BoxDecoration (
              color: Color.fromARGB(255, 21, 21, 21),
            ),
            
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    // octiconupload16CgE (67:19)
                    margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 0*fem, 18*fem),
                    width: 16*fem,
                    height: 16*fem,
                  ),
                  Container(
                    // welcomeglalXTc (67:34)
                    margin: EdgeInsets.fromLTRB(24*fem, 0*fem, 0*fem, 30*fem),
                    child: RichText(
                      text: TextSpan(
                        style: SafeGoogleFont (
                          'Poppins',
                          fontSize: 24*ffem,
                          height: 1.5*ffem/fem,
                          color: const Color(0xffffffff),
                        ),
                        children: [
                          const TextSpan(
                            text: 'Welcome, ',
                          ),
                          TextSpan(
                            text: 'Glal',
                            style: SafeGoogleFont (
                              'Poppins',
                              fontSize: 24*ffem,
                              fontWeight: FontWeight.w700,
                              height: 1.5*ffem/fem,
                              color: const Color(0xffffffff),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    // autogroupkcs2TEn (D9vhZQ42H1vcA18EzyKCS2)
                    margin: EdgeInsets.fromLTRB(24*fem, 0*fem, 24*fem, 11*fem),
                    padding: EdgeInsets.fromLTRB(26*fem, 19*fem, 26*fem, 31*fem),
                    width: double.infinity,
                    decoration: BoxDecoration (
                      color: const Color(0xff1d1d1d),
                      borderRadius: BorderRadius.circular(24*fem),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          // userinfoXkS (67:54)
                          margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 0*fem, 18*fem),
                          child: Text(
                            'User info:',
                            style: SafeGoogleFont (
                              'Poppins',
                              fontSize: 16*ffem,
                              height: 1.5*ffem/fem,
                              color: const Color(0xffeeeeee),
                            ),
                          ),
                        ),
                        Container(
                          // autogroupsjea2x6 (D9vhiox1LsSkCewcKTSJEA)
                          margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 51*fem, 3*fem),
                          width: double.infinity,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                // cmxqk (67:55)
                                margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 101*fem, 0*fem),
                                child: RichText(
                                  text: TextSpan(
                                    style: SafeGoogleFont (
                                      'Poppins',
                                      fontSize: 16*ffem,
                                      height: 1.5*ffem/fem,
                                      color: const Color(0xffeeeeee),
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '182',
                                        style: SafeGoogleFont (
                                          'Poppins',
                                          fontSize: 16*ffem,
                                          fontWeight: FontWeight.w700,
                                          height: 1.5*ffem/fem,
                                          color: const Color(0xffeeeeee),
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ' ',
                                      ),
                                      TextSpan(
                                        text: 'Cm',
                                        style: SafeGoogleFont (
                                          'Poppins',
                                          fontSize: 16*ffem,
                                          height: 1.5*ffem/fem,
                                          color: const Color(0xff12aaff),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                // diagnosisqHG (67:59)
                                'Diagnosis:',
                                style: SafeGoogleFont (
                                  'Poppins',
                                  fontSize: 16*ffem,
                                  height: 1.5*ffem/fem,
                                  color: const Color(0xff12aaff),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          // clearyPU (67:60)
                          margin: EdgeInsets.fromLTRB(160*fem, 0*fem, 0*fem, 5*fem),
                          child: Text(
                            'Clear',
                            style: SafeGoogleFont (
                              'Poppins',
                              fontSize: 16*ffem,
                              fontWeight: FontWeight.w700,
                              height: 1.5*ffem/fem,
                              color: const Color(0xffeeeeee),
                            ),
                          ),
                        ),
                        Container(
                          // yearsoldJAr (67:56)
                          margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 0*fem, 37*fem),
                          child: RichText(
                            text: TextSpan(
                              style: SafeGoogleFont (
                                'Poppins',
                                fontSize: 16*ffem,
                                height: 1.5*ffem/fem,
                                color: const Color(0xffeeeeee),
                              ),
                              children: [
                                TextSpan(
                                  text: '23',
                                  style: SafeGoogleFont (
                                    'Poppins',
                                    fontSize: 16*ffem,
                                    fontWeight: FontWeight.w700,
                                    height: 1.5*ffem/fem,
                                    color: const Color(0xffeeeeee),
                                  ),
                                ),
                                const TextSpan(
                                  text: ' ',
                                ),
                                TextSpan(
                                  text: 'Years old',
                                  style: SafeGoogleFont (
                                    'Poppins',
                                    fontSize: 16*ffem,
                                    height: 1.5*ffem/fem,
                                    color: const Color(0xff12aaff),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          // maleoWv (67:57)
                          'Male',
                          style: SafeGoogleFont (
                            'Poppins',
                            fontSize: 16*ffem,
                            fontWeight: FontWeight.w700,
                            height: 1.5*ffem/fem,
                            color: const Color(0xffeeeeee),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    // frame1jvN (67:77)
                    margin: EdgeInsets.fromLTRB(24*fem, 0*fem, 24*fem, 0*fem),
                    padding: EdgeInsets.fromLTRB(26*fem, 19*fem, 29*fem, 64*fem),
                    width: double.infinity,
                    decoration: BoxDecoration (
                      color: const Color(0xff1d1d1d),
                      borderRadius: BorderRadius.circular(24*fem),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          // pastresultsCJA (67:37)
                          margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 193*fem, 21*fem),
                          child: Text(
                            'past results:',
                            style: SafeGoogleFont (
                              'Poppins',
                              fontSize: 16*ffem,
                              height: 1.5*ffem/fem,
                              color: const Color(0xffeeeeee),
                            ),
                          ),
                        ),
                        Container(
                          // group8J6J (67:73)
                          margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 0*fem, 17*fem),
                          padding: EdgeInsets.fromLTRB(16*fem, 11*fem, 154*fem, 12*fem),
                          width: double.infinity,
                          decoration: BoxDecoration (
                            color: const Color(0xff2b2b2b),
                            borderRadius: BorderRadius.circular(10*fem),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                // autogrouptfkkapW (D9vimwrodh1ohgn5vqTFKk)
                                margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 7*fem, 0*fem),
                                width: 20*fem,
                                height: 20*fem,
                                child: Image.asset(
                                  'assets/page-1/images/auto-group-tfkk.png',
                                  width: 20*fem,
                                  height: 20*fem,
                                ),
                              ),
                              Text(
                                // result12pdfgsY (67:39)
                                'Result12.pdf',
                                style: SafeGoogleFont (
                                  'Poppins',
                                  fontSize: 16*ffem,
                                  height: 1.5*ffem/fem,
                                  color: const Color(0xffeeeeee),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          // group9CL6 (67:74)
                          margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 0*fem, 17*fem),
                          padding: EdgeInsets.fromLTRB(16*fem, 11*fem, 154*fem, 12*fem),
                          width: double.infinity,
                          decoration: BoxDecoration (
                            color: const Color(0xff2b2b2b),
                            borderRadius: BorderRadius.circular(10*fem),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                // autogrouphzredwC (D9viuXUWTSzvhFoGwMHZrE)
                                margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 7*fem, 0*fem),
                                width: 20*fem,
                                height: 20*fem,
                                child: Image.asset(
                                  'assets/page-1/images/auto-group-hzre.png',
                                  width: 20*fem,
                                  height: 20*fem,
                                ),
                              ),
                              Text(
                                // result12pdfudp (67:62)
                                'Result12.pdf',
                                style: SafeGoogleFont (
                                  'Poppins',
                                  fontSize: 16*ffem,
                                  height: 1.5*ffem/fem,
                                  color: const Color(0xffeeeeee),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          // group103EE (67:75)
                          padding: EdgeInsets.fromLTRB(16*fem, 11*fem, 154*fem, 14*fem),
                          width: double.infinity,
                          decoration: BoxDecoration (
                            color: const Color(0xff2b2b2b),
                            borderRadius: BorderRadius.circular(10*fem),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                // autogroupr6bgx6J (D9vj277sshbrZsUYsLR6bG)
                                margin: EdgeInsets.fromLTRB(0*fem, 0*fem, 7*fem, 0*fem),
                                width: 20*fem,
                                height: 20*fem,
                                child: Image.asset(
                                  'assets/page-1/images/auto-group-r6bg.png',
                                  width: 20*fem,
                                  height: 20*fem,
                                ),
                              ),
                              Text(
                                // result12pdfG6z (67:66)
                                'Result12.pdf',
                                style: SafeGoogleFont (
                                  'Poppins',
                                  fontSize: 16*ffem,
                                  height: 1.5*ffem/fem,
                                  color: const Color(0xffeeeeee),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                   Container(
                // autogroupfemuhYS (D9veuooGzqTp4i2cfdFEMU)
                width: double.infinity,
                height: 150*fem,
                child: Stack(
                  children: [
                    Positioned(
                      // navi
                      left: 24*fem,
                      top: 52*fem,
                      child: Align(
                        child: SizedBox(
                          width: 345*fem,
                          height: 76*fem,
                          child: Container(
                            decoration: BoxDecoration (
                              borderRadius: BorderRadius.circular(24*fem),
                              color: const Color(0xff1d1d1d),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // home icon
                      left: 139*fem,
                      top: 67*fem,
                      child: Align(
                        child: SizedBox(
                          width: 28*fem,
                          height: 28*fem,
                          child: TextButton(
                            onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const Home(firstName: '',))
                      );},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Image.asset(
                              'assets/page-1/images/vector-7wt.png',
                              width: 28*fem,
                              height: 28*fem,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // results icon 
                      left: 48*fem,
                      top: 68*fem,
                      child: Align(
                        child: SizedBox(
                          width: 35*fem,
                          height: 25*fem,
                          child: TextButton(
                            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const Results())
                      );},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Image.asset(
                              'assets/page-1/images/vector-PbC.png',
                              width: 35*fem,
                              height: 25*fem,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // profile icon
                      left: 223*fem,
                      top: 67*fem,
                      child: Align(
                        child: SizedBox(
                          width: 27*fem,
                          height: 27*fem,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Image.asset(
                              'assets/page-1/images/group-3-hBk.png',
                              width: 27*fem,
                              height: 27*fem,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // settings icon
                      left: 306*fem,
                      top: 68*fem,
                      child: Align(
                        child: SizedBox(
                          width: 25*fem,
                          height: 26*fem,
                          child: TextButton(
                            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const Settings())
                      );},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Image.asset(
                              'assets/page-1/images/vector-Hjk.png',
                              width: 25*fem,
                              height: 26*fem,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // home text
                      left: 139*fem,
                      top: 99*fem,
                      child: Align(
                        child: SizedBox(
                          width: 30*fem,
                          height: 15*fem,
                          child: TextButton(
                            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const Home(firstName: '',))
                      );},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Text(
                              'home',
                              style: SafeGoogleFont (
                                'Poppins',
                                fontSize: 10*ffem,
                                height: 1.5*ffem/fem,
                                color: const Color(0xff898989),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // results text
                      left: 49*fem,
                      top: 99*fem,
                      child: Align(
                        child: SizedBox(
                          width: 36*fem,
                          height: 15*fem,
                          child: TextButton(
                            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const Results())
                      );},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Text(
                              'Results',
                              style: SafeGoogleFont (
                                'Poppins',
                                fontSize: 10*ffem,
                                height: 1.5*ffem/fem,
                                color: const Color(0xff898989),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // profile text 
                      left: 222*fem,
                      top: 99*fem,
                      child: Align(
                        child: SizedBox(
                          width: 31*fem,
                          height: 15*fem,
                          child: TextButton(
                            onPressed: () {
                      },
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Text(
                              'Profile',
                              style: SafeGoogleFont (
                                'Poppins',
                                fontSize: 10*ffem,
                                height: 1.5*ffem/fem,
                                color: const Color(0xff12aaff),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // settings text
                      left: 299*fem,
                      top: 99*fem,
                      child: Align(
                        child: SizedBox(
                          width: 41*fem,
                          height: 15*fem,
                          child: TextButton(
                            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const Settings())
                      );},
                            style: TextButton.styleFrom (
                              padding: EdgeInsets.zero,
                            ),
                            child: Text(
                              'Settings',
                              style: SafeGoogleFont (
                                'Poppins',
                                fontSize: 10*ffem,
                                height: 1.5*ffem/fem,
                                color: const Color(0xff898989),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
                ],
              ),
            ),
          ),
              );
  }
}