import 'package:dermalens/core/crud.dart';
import 'package:dermalens/components/customtextform.dart';
// import 'package:dermalens/components/valid.dart';
import 'package:dermalens/constant/linkapi.dart';
import 'package:dermalens/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:dermalens/utils.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  _SignupState createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  GlobalKey<FormState> formstate = GlobalKey();
  Crud crud = Crud();

  bool isLoading = false;

  TextEditingController firstname = TextEditingController();
  TextEditingController lastname = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();
  TextEditingController phone = TextEditingController();

 signUp() async {
  // if (formstate.currentState != null && formstate.currentState!.validate()) {
    setState(() {
      isLoading = true;
    });

    var response = await crud.postRequset(linkSignUp, {
        "firstname": firstname.text,
        "lastname": lastname.text,
        "email": email.text,
        "password": password.text,
        "confirmpassword": confirmpassword.text,
        "phone": phone.text,
      });

      setState(() {
        isLoading = false;
      });

      if (response['status'] == "success") {
        Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
      } else {
        // Handle signup failure (e.g., show an error message to the user)
        print("SignUp Fail");
      }
    // } catch (error) {
    //   // Handle any exceptions that occur during the signup process
    //   print("Error during signup: $error");
    // }
  }



  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.fromLTRB(
                    26 * fem, 112 * fem, 22 * fem, 76 * fem),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 21, 21, 21),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 40 * fem, // Add proper height
                    ),
                    Text(
                      'Signup',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 40 * ffem,
                        fontWeight: FontWeight.w800,
                        height: 1.5 * ffem / fem,
                        color: Color(0xffffffff),
                      ),
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    Text(
                      'Please Signup to continue',
                      style: SafeGoogleFont(
                        'Poppins',
                        fontSize: 16 * ffem,
                        fontWeight: FontWeight.w300,
                        height: 1.5 * ffem / fem,
                        color: Color(0xffaeaeae),
                      ),
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    CustTextFormSign(
                      mycontroller: email,
                      hintText: 'Email',
                      // valid: (val) {
                      //   return validInput(val!, 7, 40);
                      // },
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustTextFormSign(
                            mycontroller: firstname,
                            hintText: 'First name',
                            // valid: (val) {
                            //   return validInput(val!, 3, 20);
                            // },
                          ),
                        ),
                        SizedBox(
                          width: 10 * fem,
                          // Add proper width
                        ),
                        Expanded(
                          child: CustTextFormSign(
                            mycontroller: lastname,
                            hintText: 'Last name',
                            // valid: (val) {
                            //   return validInput(val!, 3, 20);
                            // },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    CustTextFormSign(
                      mycontroller: password,
                      hintText: 'Password',
                      // valid: (val) {
                      //   return validInput(val!, 8, 32);
                      // },
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    CustTextFormSign(
                      mycontroller: confirmpassword,
                      hintText: 'Confirm password',
                      // valid: (val) {
                      //   return validInput(val!, 8, 32);
                      // },
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    Row(
                      children: [
                        Container(
                          width: 100 * fem, // Add proper width
                          decoration: BoxDecoration(
                            color: Color(0xff1d1d1d),
                            borderRadius:
                                BorderRadius.circular(9.1428565979 * fem),
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: 5 * fem, horizontal: 10 * fem),
                          child: DropdownButton<String?>(
                            value: 'Item1',
                            onChanged: (String? newValue) {},
                            items: const [
                              DropdownMenuItem<String>(
                                value: 'Item1',
                                child: Text('Item1'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'Item2',
                                child: Text('Item2'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'Item3',
                                child: Text('Item3'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'Item4',
                                child: Text('Item4'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'Item5',
                                child: Text('Item5'),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 10 * fem, // Add proper width
                        ),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Color(0xff1d1d1d),
                              borderRadius:
                                  BorderRadius.circular(9.1428565979 * fem),
                            ),
                            child: TextFormField(
                              // validator: (val) {
                              //   return validInput(val!, 3, 20);
                              // },
                              controller: phone,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 15 * fem, horizontal: 10 * fem),
                                hintText: 'Phone number',
                                hintStyle: TextStyle(color: Color(0xffaeaeae)),
                              ),
                              style: SafeGoogleFont(
                                'Poppins',
                                fontSize: 16 * ffem,
                                fontWeight: FontWeight.w300,
                                height: 1.5 * ffem / fem,
                                color: Color.fromARGB(249, 255, 255, 255),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    Container(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () async {
                          await signUp();
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                        ),
                        child: Container(
                          width: double.infinity,
                          height: 59 * fem,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(66 * fem),
                            gradient: const LinearGradient(
                              begin: Alignment(2.543, -1.776),
                              end: Alignment(-1.097, 1),
                              colors: <Color>[
                                Color(0xff023994),
                                Color(0xff12aaff)
                              ],
                              stops: [0, 1],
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
                                color: Color(0xffffffff),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'already have an account?',
                          style: TextStyle(
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w300,
                            height: 1.5 * ffem / fem,
                            color: Color(0xffaeaeae),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Login()));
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
                              color: Color(0xff11a3f8),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20 * fem, // Add proper height
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
