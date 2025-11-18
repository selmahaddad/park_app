import 'package:flutter/material.dart';
import 'package:park_me/global/gloabal.dart';
import 'package:park_me/view/auth/login_view.dart';
import 'package:park_me/view/staff/info_screen.dart';
import 'package:park_me/view/user/profile_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({Key? key}) : super(key: key);

  @override
  _SplashViewState createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  void startTimer() {
    Future.delayed(const Duration(seconds: 5), () {
      if(uId!=null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => userType == "worker"? const InfoScreen():const ProfileView(),),);
      }else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginView(),),);
      }
    });
  }

  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome to",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              height: MediaQuery.of(context).size.height*0.25,
              width: MediaQuery.of(context).size.width*0.65,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage("images/logoBlue.png"),),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "ParkJo © 2022",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal,color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
