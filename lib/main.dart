import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:park_me/global/gloabal.dart';
import 'package:park_me/view/splash/splash_view.dart';

import 'global/cache/cache_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await CacheHelper.init();

  if(CacheHelper.getData(key: "uId")!=null){
    uId = CacheHelper.getData(key: "uId");
  }
  if(CacheHelper.getData(key: "userType")!=null){
    userType = CacheHelper.getData(key: "userType");
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print("uId $uId");
    return const MaterialApp(
      //theme:ThemeData.dark(true),
      debugShowCheckedModeBanner: false,
      home: SplashView(),

    );
  }
}
