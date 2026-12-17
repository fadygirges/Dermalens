// import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dermalens/core/crud.dart';
import 'package:dermalens/constant/linkapi.dart';
// import 'package:dermalens/main.dart';
import 'package:dermalens/pages/signup.dart';
import 'package:flutter/material.dart';
import 'package:dermalens/utils.dart';
// import 'package:dermalens/pages/home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  GlobalKey<FormState> formstate = GlobalKey();

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  Crud crud = Crud();

  bool isLoading = false;

  login() async {

        setState(() {
      isLoading = true;
    });

    var response = await crud.postRequset(linkLogin, {
      "email": email.text,
      "password": password.text,
    });

     setState(() {
        isLoading = false;
      });


    if (response['status'] == "success" ){
      // sharedpref.setString("id", response['data']['id'].toString());
      // sharedpref.setString("firstname", response['data']['firstname']);
      // sharedpref.setString("email", response['data']['email']);
      Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
      } else {
         print("Login Fail");
      //  AwesomeDialog(context: context,
      //  btnCancel: Text("Cancel"),
      //  title: "Alerts",
      //  body: Text(
      //   "Email or password is incorrect",))
      //   ..show();
      }
    }
  

  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SizedBox(
        width: double.infinity,
        child: Container(
          // login page
          width: double.infinity,
          height: 852 * fem,
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 21, 21, 21),
          ),
          child: Stack(
            children: [
              Positioned(
                // login banner
                left: 26 * fem,
                top: 146 * fem,
                child: Align(
                  child: SizedBox(
                    width: 113 * fem,
                    height: 60 * fem,
                    child: Text(
                      'Login',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 40 * ffem,
                        fontWeight: FontWeight.w800,
                        height: 1.5 * ffem / fem,
                        color: const Color(0xffffffff),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                // please login tocontinue
                left: 26 * fem,
                top: 206 * fem,
                child: Align(
                  child: SizedBox(
                    width: 250 * fem,
                    height: 24 * fem,
                    child: Text(
                      'Please login to continue',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 16 * ffem,
                        fontWeight: FontWeight.w300,
                        height: 1.5 * ffem / fem,
                        color: const Color(0xffaeaeae),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                // forgetpassword
                left: 126 * fem,
                top: 560 * fem,
                child: Align(
                  child: SizedBox(
                    width: 141 * fem,
                    height: 24 * fem,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                      ),
                      child: Text(
                        'Forget password?',
                        style: SafeGoogleFont(
                          'Poppins',
                          fontSize: 16 * ffem,
                          fontWeight: FontWeight.w300,
                          height: 1.5 * ffem / fem,
                          color: const Color(0xff11a3f8),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                // if you dont have account
                left: 87 * fem,
                top: 704 * fem,
                child: Align(
                  child: SizedBox(
                    width: 223 * fem,
                    height: 24 * fem,
                    child: Text(
                      'You don’t have an account?',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 16 * ffem,
                        fontWeight: FontWeight.w300,
                        height: 1.5 * ffem / fem,
                        color: const Color(0xffaeaeae),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                // click here
                left: 160 * fem,
                top: 728 * fem,
                child: Align(
                  child: SizedBox(
                    width: 78 * fem,
                    height: 24 * fem,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Signup()));
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                      ),
                      child: Text(
                        'Click here',
                        style: SafeGoogleFont(
                          'Poppins',
                          fontSize: 16 * ffem,
                          fontWeight: FontWeight.w300,
                          height: 1.5 * ffem / fem,
                          color: const Color(0xff11a3f8),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                // login box
                left: 26 * fem,
                top: 269 * fem,
                child: Align(
                  child: SizedBox(
                    width: 345 * fem,
                    height: 67 * fem,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xff262626),
                        borderRadius: BorderRadius.circular(9.1428565979 * fem),
                      ),
                      child: TextFormField(
                        controller: email,
                          decoration: InputDecoration(
                            prefixIcon:
                                Image.asset('lib/icons/Email.png', scale: 2.5),
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: EdgeInsets.fromLTRB(
                                18 * fem, 22 * fem, 50 * fem, 23 * fem),
                            hintText: 'Email',
                            hintStyle:
                                const TextStyle(color: Color(0xffaeaeae)),
                          ),
                          style: SafeGoogleFont(
                            'Poppins',
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w300,
                            height: 1.5 * ffem / fem,
                            color: const Color.fromARGB(250, 255, 247, 247),
                          )),
                    ),
                  ),
                ),
              ),
              Positioned(
                // password box
                left: 26 * fem,
                top: 351 * fem,
                child: Align(
                  child: SizedBox(
                    width: 345 * fem,
                    height: 67 * fem,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xff1d1d1d),
                        borderRadius: BorderRadius.circular(9.1428565979 * fem),
                      ),
                      child: TextFormField(
                        controller: password,
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: Image.asset(
                            'lib/icons/Password.png',
                            scale: 2.5,
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.fromLTRB(
                              50 * fem, 22 * fem, 50 * fem, 21 * fem),
                          hintText: 'Password',
                          hintStyle: const TextStyle(color: Color(0xffaeaeae)),
                        ),
                        style: SafeGoogleFont(
                          'Poppins',
                          fontSize: 16 * ffem,
                          fontWeight: FontWeight.w300,
                          height: 1.5 * ffem / fem,
                          color: const Color.fromARGB(250, 255, 247, 247),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                // continue button
                left: 62 * fem,
                top: 491 * fem,
                child: TextButton(
                  onPressed: () async {
                          await login();
                        },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                  ),
                  child: Container(
                    width: 269 * fem,
                    height: 59 * fem,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(66 * fem),
                      gradient: const LinearGradient(
                        begin: Alignment(2.543, -1.776),
                        end: Alignment(-1.097, 1),
                        colors: <Color>[Color(0xff023994), Color(0xff12aaff)],
                        stops: <double>[0, 1],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Continue',
                        style: SafeGoogleFont(
                          'Poppins',
                          fontSize: 24 * ffem,
                          fontWeight: FontWeight.w700,
                          height: 1.5 * ffem / fem,
                          color: const Color(0xffffffff),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
