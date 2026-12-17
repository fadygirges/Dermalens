// import 'package:dermalens/bindings/intialbindings.dart';
import 'package:dermalens/pages/home.dart';
import 'package:dermalens/pages/login.dart';
import 'package:dermalens/pages/signup.dart';
import 'package:flutter/material.dart';
import 'package:dermalens/utils.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// late SharedPreferences sharedpref;
void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // sharedpref = await SharedPreferences.getInstance();
  runApp(const dermalens());
}

class dermalens extends StatelessWidget {
  const dermalens({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'dermalens',
      initialRoute: "login",
      // sharedpref.getString("id") == null ? "login" : "home",
      debugShowCheckedModeBanner: false,
      scrollBehavior: MyCustomScrollBehavior(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // initialBinding:IntialBindings(),
      // home: const Home(),
      routes: {
        "home": (context) => const Home(firstName: '',),
        "login": (context) => const Login(),
        "signup": (context) => const Signup(),
      },
    );
  }
}
