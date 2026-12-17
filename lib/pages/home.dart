import 'dart:io';

import 'package:dermalens/pages/profile.dart';
import 'package:dermalens/pages/results.dart';
import 'package:dermalens/pages/settings.dart';
import 'package:flutter/material.dart';
import 'package:dermalens/utils.dart';
import 'package:image_picker/image_picker.dart';

class Home extends StatefulWidget {
   final String firstName;

  const Home({super.key, required this.firstName});



  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  File? myfile;

  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Scaffold(
        body: SizedBox(
      width: double.infinity,
      child: Container(
        // homescreen
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 21, 21, 21),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.fromLTRB(
                        0 * fem, 0 * fem, 0 * fem, 70 * fem),
                    width: 16 * fem,
                    height: 16 * fem,
                  ),
                  Container(
                    // welcome
                    margin: EdgeInsets.fromLTRB(
                        24 * fem, 0 * fem, 0 * fem, 18 * fem),
                    child: RichText(
                      text: TextSpan(
                        style: SafeGoogleFont(
                          'Poppins',
                          fontSize: 24 * ffem,
                          height: 1.5 * ffem / fem,
                          color: const Color(0xffffffff),
                        ),
                        children: [
                          const TextSpan(
                            text: 'Welcome, ',
                          ),
                          TextSpan(
                            text: widget.firstName,
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 24 * ffem,
                              fontWeight: FontWeight.w700,
                              height: 1.5 * ffem / fem,
                              color: const Color(0xffffffff),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(
                        22 * fem, 0 * fem, 26 * fem, 32 * fem),
                    padding: EdgeInsets.fromLTRB(
                        26 * fem, 19 * fem, 29 * fem, 25 * fem),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xff1d1d1d),
                      borderRadius: BorderRadius.circular(24 * fem),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          // pastresult
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 0 * fem, 21 * fem),
                          child: Text(
                            'past result:',
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 16 * ffem,
                              height: 1.5 * ffem / fem,
                              color: const Color(0xffeeeeee),
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.fromLTRB(
                              16 * fem, 11 * fem, 154 * fem, 12 * fem),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xff2b2b2b),
                            borderRadius: BorderRadius.circular(10 * fem),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 0 * fem, 7 * fem, 0 * fem),
                                width: 20 * fem,
                                height: 20 * fem,
                                child: Image.asset(
                                  'assets/page-1/images/auto-group-k4ge.png',
                                  width: 20 * fem,
                                  height: 20 * fem,
                                ),
                              ),
                              Text(
                                'Result12.pdf',
                                style: SafeGoogleFont(
                                  'Poppins',
                                  fontSize: 16 * ffem,
                                  height: 1.5 * ffem / fem,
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
                    // new analysis
                    margin: EdgeInsets.fromLTRB(
                        24 * fem, 0 * fem, 0 * fem, 18 * fem),
                    child: Text(
                      'New analysis',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 24 * ffem,
                        height: 1.5 * ffem / fem,
                        color: const Color(0xffffffff),
                      ),
                    ),
                  ),
                  Container(
                    // box
                    margin: EdgeInsets.fromLTRB(
                        24 * fem, 0 * fem, 24 * fem, 32 * fem),
                    padding: EdgeInsets.fromLTRB(
                        24 * fem, 20 * fem, 36 * fem, 23 * fem),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xff1d1d1d),
                      borderRadius: BorderRadius.circular(24 * fem),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          // photo for the analysis
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 1 * fem, 44 * fem),
                          constraints: BoxConstraints(
                            maxWidth: 284 * fem,
                          ),
                          child: Text(
                            'Please provide a photo of your skin condition',
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 16 * ffem,
                              height: 1.5 * ffem / fem,
                              color: const Color(0xffeeeeee),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              5 * fem, 0 * fem, 0 * fem, 0 * fem),
                          width: double.infinity,
                          height: 44 * fem,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                // take photo
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 0 * fem, 16 * fem, 0 * fem),
                                child: TextButton(
                                  onPressed: () async {
                                    XFile? xfile = await ImagePicker()
                                        .pickImage(source: ImageSource.camera);
                                    myfile = File(xfile!.path);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                  ),
                                  child: Container(
                                    width: 132 * fem,
                                    height: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          49.8873214722 * fem),
                                      gradient: const LinearGradient(
                                        begin: Alignment(2.543, -1.776),
                                        end: Alignment(-1.097, 1),
                                        colors: <Color>[
                                          Color(0xff023994),
                                          Color(0xff12aaff)
                                        ],
                                        stops: <double>[0, 1],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Take photo',
                                        style: SafeGoogleFont(
                                          'Poppins',
                                          fontSize: 16 * ffem,
                                          fontWeight: FontWeight.w400,
                                          height: 1.5 * ffem / fem,
                                          color: const Color(0xffeeeeee),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                    XFile? xfile = await ImagePicker()
                                        .pickImage(source: ImageSource.gallery);
                                    myfile = File(xfile!.path);
                                  },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Container(
                                  padding: EdgeInsets.fromLTRB(
                                      25 * fem, 10 * fem, 28 * fem, 10 * fem),
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        49.8873214722 * fem),
                                    border: const Border(),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.fromLTRB(0 * fem,
                                            0.75 * fem, 7 * fem, 0 * fem),
                                        width: 14 * fem,
                                        height: 12.75 * fem,
                                        child: Image.asset(
                                          'assets/page-1/images/auto-group-bsgw.png',
                                          width: 14 * fem,
                                          height: 12.75 * fem,
                                        ),
                                      ),
                                      Text(
                                        // upload
                                        'Upload',
                                        style: SafeGoogleFont(
                                          'Poppins',
                                          fontSize: 16 * ffem,
                                          height: 1.5 * ffem / fem,
                                          color: const Color(0xff12aaff),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    // results
                    margin: EdgeInsets.fromLTRB(
                        24 * fem, 0 * fem, 0 * fem, 7 * fem),
                    child: Text(
                      'Results',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 24 * ffem,
                        height: 1.5 * ffem / fem,
                        color: const Color(0xffffffff),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(
                        24 * fem, 0 * fem, 24 * fem, 0 * fem),
                    padding: EdgeInsets.fromLTRB(
                        16 * fem, 11 * fem, 209 * fem, 12 * fem),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xff2b2b2b),
                      borderRadius: BorderRadius.circular(10 * fem),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 7 * fem, 0 * fem),
                          width: 20 * fem,
                          height: 20 * fem,
                          child: Image.asset(
                            'assets/page-1/images/auto-group-eman.png',
                            width: 20 * fem,
                            height: 20 * fem,
                          ),
                        ),
                        Text(
                          // result12pdfZBL (40:87)
                          'Result12.pdf',
                          style: SafeGoogleFont(
                            'Poppins',
                            fontSize: 16 * ffem,
                            height: 1.5 * ffem / fem,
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
              margin: EdgeInsets.fromLTRB(0 * fem, 5 * fem, 0 * fem, 0 * fem),
              width: double.infinity,
              height: 150 * fem,
              child: Stack(
                children: [
                  Positioned(
                    left: 24 * fem,
                    top: 52 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 345 * fem,
                        height: 76 * fem,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24 * fem),
                            color: const Color(0xff1d1d1d),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // home button
                    left: 139 * fem,
                    top: 67 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 28 * fem,
                        height: 28 * fem,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Image.asset(
                            'assets/page-1/images/vector-WSA.png',
                            width: 28 * fem,
                            height: 28 * fem,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // results button
                    left: 48 * fem,
                    top: 68 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 35 * fem,
                        height: 25 * fem,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Results()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Image.asset(
                            'assets/page-1/images/vector-PbC.png',
                            width: 35 * fem,
                            height: 25 * fem,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // Profile button
                    left: 223 * fem,
                    top: 67 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 27 * fem,
                        height: 27 * fem,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Profile()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Image.asset(
                            'assets/page-1/images/group-3-pwG.png',
                            width: 27 * fem,
                            height: 27 * fem,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // settings button
                    left: 306 * fem,
                    top: 68 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 25 * fem,
                        height: 26 * fem,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Settings()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Image.asset(
                            'assets/page-1/images/vector-Hjk.png',
                            width: 25 * fem,
                            height: 26 * fem,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // home text
                    left: 139 * fem,
                    top: 99 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 30 * fem,
                        height: 15 * fem,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            'home',
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 10 * ffem,
                              height: 1.5 * ffem / fem,
                              color: const Color(0xff12aaff),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // results text
                    left: 49 * fem,
                    top: 99 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 36 * fem,
                        height: 15 * fem,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Results()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            'Results',
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 10 * ffem,
                              height: 1.5 * ffem / fem,
                              color: const Color(0xff898989),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // profile text
                    left: 222 * fem,
                    top: 99 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 31 * fem,
                        height: 15 * fem,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Profile()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            'Profile',
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 10 * ffem,
                              height: 1.5 * ffem / fem,
                              color: const Color(0xff898989),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // settings text
                    left: 299 * fem,
                    top: 99 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 41 * fem,
                        height: 15 * fem,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Settings()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            'Settings',
                            style: SafeGoogleFont(
                              'Poppins',
                              fontSize: 10 * ffem,
                              height: 1.5 * ffem / fem,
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
    ));
  }
}
