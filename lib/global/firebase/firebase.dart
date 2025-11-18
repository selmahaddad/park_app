import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:park_me/components/components.dart';
import 'package:park_me/global/cache/cache_helper.dart';
import 'package:park_me/view/staff/info_screen.dart';
import 'package:park_me/view/user/profile_view.dart';

import '../gloabal.dart';

  void userLogin({
  required String email,
  required String password,
  required BuildContext context,
  var buttonFunction,
})  {
  FirebaseAuth.instance.signInWithEmailAndPassword(email: email,password: password,).then((value) {
    uId = value.user!.uid.toString();
    CacheHelper.saveData(key: "uId", value: value.user!.uid.toString());//cached
    getUserType(context,uId);
    showToast(text: "success", state: ToastStates.SUCCESS);
  }).catchError((error) {
    var msg = error.toString().split("] ")[1];
    showToast(text: msg.toString(), state: ToastStates.ERROR);
    print(error);
  }).then((value) => buttonFunction(),);
}

void getUserType(context,uId) {
  print("GET USER TYPE");
  FirebaseFirestore.instance.collection("users").get().then((value) {
    value.docs.forEach((element) {
        if(uId.toString() == element.data()['uId'].toString()){
          userType = element.data()['type'];
          CacheHelper.saveData(key: "userType", value: element.data()['type']);//cached
          print("userType $userType");
          if(userType == "worker"){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => InfoScreen(),));
          }else{
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfileView(),));
          }
        }
      });
    carNumG = null;
    carNameG = null;
    carColorG = null;

  }).catchError((error) {
    var msg = error.toString().split("] ")[1];
    showToast(text: msg.toString(), state: ToastStates.ERROR);
    print("ERROR");
  });
}