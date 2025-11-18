import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:park_me/global/cache/cache_helper.dart';
import 'package:park_me/view/auth/login_view.dart';

var uId;
var userType;

var carNumG;
var carNameG;
var carColorG;

logoutFunction({required BuildContext context}){
  FirebaseAuth.instance.signOut();
  CacheHelper.removeData(key: "uId");
  CacheHelper.removeData(key: "userType");
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginView()));
}