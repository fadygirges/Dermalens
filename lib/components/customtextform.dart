import 'package:dermalens/utils.dart';
import 'package:flutter/material.dart';

class CustTextFormSign extends StatelessWidget {
  final String hintText;
  // final String? Function(String?) valid;
  
  final TextEditingController mycontroller;
  const CustTextFormSign(
      {Key? key, required this.hintText,  required this.mycontroller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      margin: EdgeInsets.fromLTRB(0 * fem, 0 * fem, 0 * fem, 16 * fem),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xff262626),
        borderRadius: BorderRadius.circular(9.1428565979 * fem),
      ),
      child: TextFormField(
        // validator: valid,
        controller: mycontroller,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding:
              EdgeInsets.fromLTRB(18 * fem, 19 * fem, 120 * fem, 22 * fem),
              hintText: hintText,
              hintStyle: TextStyle(color: Color(0xffaeaeae)),
        ),
        style: SafeGoogleFont(
          'Poppins',
          fontSize: 16 * ffem,
          fontWeight: FontWeight.w300,
          height: 1.5 * ffem / fem,
          color: const Color.fromARGB(250, 255, 247, 247),
        ),
      ),
    );
  }
}
